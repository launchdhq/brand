# frozen_string_literal: true

require "test_helper"

class ContrastTest < Minitest::Test
  CSS = File.read(File.expand_path("../app/assets/tailwind/launchd_brand/engine.css", __dir__))
  LIGHT = CSS[/:root\s*\{[^}]*\}/]
  DARK = CSS[/prefers-color-scheme:\s*dark\)\s*\{\s*:root\s*\{[^}]*\}/]

  # whose-components draws form fields with border-field-border on bg-surface, and WCAG 1.4.11 asks 3:1 for that edge.
  def test_the_field_edge_reaches_3_to_1_in_light_and_dark_mode
    { light: LIGHT, dark: DARK }.each do |mode, block|
      %w[surface canvas].each do |background|
        ratio = contrast(color(block, "field-border"), color(block, background))

        assert_operator ratio, :>=, 3.0, "#{mode}: field-border on #{background} is #{ratio.round(2)}:1"
      end
    end
  end

  private

  def color(block, role)
    block[/--whose-#{role}:\s*(#\h{6})/, 1]
  end

  def contrast(first, second)
    lighter, darker = [luminance(first), luminance(second)].sort.reverse
    (lighter + 0.05) / (darker + 0.05)
  end

  def luminance(hex)
    red, green, blue = hex.delete("#").scan(/../).map { it.to_i(16) / 255.0 }
                          .map { it <= 0.03928 ? it / 12.92 : ((it + 0.055) / 1.055)**2.4 }
    (0.2126 * red) + (0.7152 * green) + (0.0722 * blue)
  end
end
