# frozen_string_literal: true

require "test_helper"

class EngineCssTest < Minitest::Test
  WHOSE_ROLES = %w[canvas surface subtle fg muted border field-border box-border box-shadow skeleton
                   secondary secondary-border secondary-hover secondary-hover-text secondary-hover-border
                   accent on-accent accent-soft accent-text].freeze
  ROLES = WHOSE_ROLES.map { "--whose-#{it}" } + %w[--launchd-highlight --launchd-on-highlight --launchd-lavender]
  CSS = File.read(File.expand_path("../app/assets/tailwind/launchd_brand/engine.css", __dir__))

  def test_light_mode_sets_every_brand_role
    light = CSS[/:root\s*\{[^}]*\}/]
    ROLES.each { assert_includes light, "#{it}:" }
  end

  def test_dark_mode_sets_every_brand_role
    dark = CSS[/prefers-color-scheme:\s*dark\)\s*\{\s*:root\s*\{[^}]*\}/]
    ROLES.each { assert_includes dark, "#{it}:" }
  end

  def test_every_font_variable_starts_with_schibsted_grotesk
    %w[--whose-font-sans --whose-font-display --font-headline].each do
      assert_match(/#{it}:\s*"Schibsted Grotesk",/, CSS)
    end
  end

  def test_the_fonts_partial_loads_only_schibsted_grotesk
    partial = File.read(File.expand_path("../app/views/launchd/brand/_fonts.html.erb", __dir__))

    assert_equal ["Schibsted+Grotesk:wght@400..800"], partial.scan(/family=([^&"]+)/).flatten
  end

  def test_the_gem_leaves_the_status_colors_to_whose_components
    %w[positive negative warning backdrop radius].each { refute_match(/--whose-#{it}/, CSS) }
  end
end
