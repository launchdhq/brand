# frozen_string_literal: true

require_relative "lib/launchd/brand/version"

Gem::Specification.new do |spec|
  spec.name = "launchd-brand"
  spec.version = Launchd::Brand::VERSION
  spec.authors = ["WeiHsi Hu"]
  spec.email = ["walzerfan@yahoo.com"]
  spec.homepage = "https://github.com/launchdhq/brand"
  spec.summary = "The Launchd brand for Rails: brand colors in light and dark mode, fonts and logos in one engine."
  spec.description = "A Rails engine with the Launchd colors, the Open Sans, League Spartan and Kanit fonts, " \
                     "and the SVG logos."
  spec.license = "MIT"

  spec.required_ruby_version = ">= 3.4"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md", "USAGE.md"]
  end

  spec.add_dependency "rails", ">= 8.1"
end
