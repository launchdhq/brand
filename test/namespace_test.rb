# frozen_string_literal: true

require "test_helper"

class NamespaceTest < Minitest::Test
  ROOT = File.expand_path("..", __dir__)

  def test_the_bundler_require_path_loads_the_namespaced_engine
    loaded = system(RbConfig.ruby, "-Ilib", "-e",
                    'require "launchd/brand"; exit Launchd::Brand::Engine.engine_name == "launchd_brand"',
                    chdir: ROOT, err: File::NULL)

    assert loaded
  end

  def test_the_views_and_images_live_under_launchd_brand
    expected = %w[
      app/views/launchd/brand/_fonts.html.erb
      app/assets/images/launchd/brand/logo-black.svg
      app/assets/images/launchd/brand/logo-white.svg
      app/assets/images/launchd/brand/icon-black.svg
      app/assets/images/launchd/brand/icon-white.svg
    ]

    assert_empty(expected.reject { |path| File.exist?(File.join(ROOT, path)) })
  end
end
