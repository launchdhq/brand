# frozen_string_literal: true

require "test_helper"

class RequireTest < Minitest::Test
  # Bundler.require tries "launchd-brand", then "launchd/brand".
  def test_the_bundler_require_path_loads_the_engine
    loaded = system(RbConfig.ruby, "-Ilib", "-e", 'require "launchd/brand"; LaunchdBrand::Engine',
                    chdir: File.expand_path("..", __dir__), err: File::NULL)

    assert loaded
  end
end
