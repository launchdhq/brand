# frozen_string_literal: true

require "test_helper"
require "fileutils"
require "open3"
require "tmpdir"

class BumpTest < Minitest::Test
  ROOT = File.expand_path("..", __dir__)
  FILES = %w[lib/launchd/brand/version.rb README.md Gemfile.lock].freeze

  def test_bump_writes_the_next_version_into_the_version_readme_and_lockfile
    Dir.mktmpdir do |dir|
      copy_release_files(dir)

      _output, status = Open3.capture2e({ "NEXT_VERSION" => "0.2.0" }, "ruby", File.join(ROOT, "bin/bump"), dir)

      assert_predicate status, :success?
      assert_includes File.read(File.join(dir, "lib/launchd/brand/version.rb")), 'VERSION = "0.2.0"'
      assert_includes File.read(File.join(dir, "README.md")), 'tag: "v0.2.0"'
      assert_equal 2, File.read(File.join(dir, "Gemfile.lock")).scan("launchd-brand (0.2.0)").size
    end
  end

  def test_bump_fails_without_a_next_version
    Dir.mktmpdir do |dir|
      copy_release_files(dir)

      _output, status = Open3.capture2e({ "NEXT_VERSION" => nil }, "ruby", File.join(ROOT, "bin/bump"), dir)

      refute_predicate status, :success?
    end
  end

  private

  def copy_release_files(dir)
    FILES.each do |file|
      FileUtils.mkdir_p(File.dirname(File.join(dir, file)))
      FileUtils.cp(File.join(ROOT, file), File.join(dir, file))
    end
  end
end
