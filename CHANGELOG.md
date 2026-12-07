# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.3.0] - 2026-12-07
### Changed
- Give boxes a shadow in place of a border, and form fields a dark edge

## [0.2.0] - 2026-12-06
### Added
- `.github/workflows/pr-to-release.yml` runs `waywho/pr-to-release`, the same action as whose-components. A `major`, `minor` or `patch` label on a merged pull request bumps the version, updates `CHANGELOG.md`, tags the release and makes a GitHub Release.
- `bin/bump` writes the next version into `lib/launchd/brand/version.rb`, the README install line and `Gemfile.lock`. The workflow runs it as `version-command`.
- `CHANGELOG.md`, with the releases 0.1.0 to 0.1.3.
- `.github/pull_request_template.md` with the changelog headings.
- A "Release" section in the README.
- `test/namespace_test.rb` checks that `require "launchd/brand"` loads `Launchd::Brand::Engine` with the engine name `launchd_brand`, and that the partial and the 4 logos are under `launchd/brand/`.
### Changed
- The module `LaunchdBrand` is now `Launchd::Brand`. The Ruby files move to `lib/launchd/brand.rb` and `lib/launchd/brand/`.
- The partial is now `launchd/brand/fonts`, and the logos are now `launchd/brand/logo-black.svg`, `launchd/brand/logo-white.svg`, `launchd/brand/icon-black.svg` and `launchd/brand/icon-white.svg`. Apps must change these paths when they move to this version.
- The engine name stays `launchd_brand`. `tailwindcss-rails` uses the engine name for `app/assets/tailwind/launchd_brand/engine.css` and for the built file `launchd_brand.css`, so apps keep their CSS import.
### Removed
- `lib/launchd_brand.rb` and `test/require_test.rb`. `test/namespace_test.rb` replaces the require test.
### Fixed
- The README now counts 11 brand colour roles. Version 0.1.3 added `skeleton`.
- `main` has no ruleset, so the built-in `GITHUB_TOKEN` can push the release commit and the tag. No deploy key is needed.
- The labels `major`, `minor` and `patch` do not exist in this repo yet. A separate `launchdhq/infra` PR adds them through `provision`.
- Tests: 2 new tests for `bin/bump`. All 7 tests pass, and Rubocop finds no problems.

## [0.1.3] - 2026-12-04
### Added
- `--whose-skeleton`: the skeleton bars are `#c8d0cc` in light mode and `#332a7c` in dark mode.

## [0.1.2] - 2026-11-16
### Changed
- The border colour is darker, so the edge of a field reaches a contrast of 3:1.

## [0.1.1] - 2026-11-15
### Fixed
- The engine loads through the Bundler require path.

## [0.1.0] - 2026-11-15
### Added
- The Launchd brand engine: the colour tokens for whose-components, the fonts and the logo.

[Unreleased]: https://github.com/launchdhq/brand/compare/v0.3.0...HEAD
[0.3.0]: https://github.com/launchdhq/brand/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/launchdhq/brand/compare/v0.1.3...v0.2.0
[0.1.3]: https://github.com/launchdhq/brand/compare/v0.1.2...v0.1.3
[0.1.2]: https://github.com/launchdhq/brand/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/launchdhq/brand/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/launchdhq/brand/releases/tag/v0.1.0
