# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]
### Changed
- Bump rubocop from 1.92.2 to 1.93.0 in the production group across 1 directory

## [0.5.1] - 2026-12-28
### Changed
- In light mode, a table, a card, a list, a modal and a card skeleton have a grey border (`#cfd6d2`). Before, the border was transparent, and the white background showed as a white line around the table header.

## [0.5.0] - 2026-12-27
### Added
- `--whose-secondary-hover`, `--whose-secondary-hover-text` and `--whose-secondary-hover-border`. In light mode, the secondary button becomes lavender on hover. In dark mode, it gets a lavender edge.
- A "Dark mode" section in `USAGE.md`.
### Changed
- Bump minitest from 5.27.0 to 6.1.0
- Light mode: the page is `#f5f7f6`, and the table header is `#eeeef8`.
- Light mode: the secondary button is `#f5f5f4` with the edge `#e7e5e4`, the same look as the `whose-components` default.
- Dark mode: the page is `#09090b`, a card is `#18181b`, and the table header is `#27272a`.
- Dark mode: borders and field edges are `#71717a`, and muted text is `#a1a1aa`.
- Dark mode: the skeleton is `#3f3f46`. The secondary button keeps `#332a7c`.

## [0.4.2] - 2026-12-22
### Added
- Add Dependabot config with grouped Bundler updates
- The gem sets `--whose-font-display`, so `h1` to `h6` use Schibsted Grotesk.
### Changed
- The brand font is Schibsted Grotesk, in the weights 400 to 800. It replaces Kanit, League Spartan and Open Sans.
- The classes `font-sans`, `font-display` and `font-headline` keep their names. All three now use Schibsted Grotesk.
- The fonts partial loads one family from Google Fonts.
- The fonts partial no longer loads weight 300. A headline with `font-light` must change to `font-normal` in the app that uses it.
- `README.md` and `USAGE.md` give the new font rules.
- This PR needs the label `minor`. The release workflow then bumps the version.
- `hub` and `site` show the new font only after each app takes the new gem version. Those are separate PRs.
### Security
- `websocket-driver` goes from 0.8.2 to 0.9.2, and `websocket-extensions` from 0.1.5 to 0.3.0.
- `rack` goes from 3.2.8 to 3.2.9.

## [0.4.1] - 2026-12-09
### Added
- `--whose-secondary: var(--whose-skeleton)`: `#c8d0cc` in light mode and `#332a7c` in dark mode. The palette gets no new shade.
- `--whose-secondary-border: transparent`.
### Changed
- `README.md` names 15 brand color roles.

## [0.4.0] - 2026-12-09
### Added
- The Tailwind font `font-headline` (Kanit), for the marketing hero headline, the `hub` sign-in panel and secondary headlines.
- A "Fonts" table in `README.md` and a "Fonts" section in `USAGE.md`, with the rule: a block has a secondary headline or a lead, never both.
### Changed
- The body font `--whose-font-sans` is Open Sans in place of Myriad Pro and Source Sans 3.
- Headings use League Spartan from `whose-components`.
- The font link loads Kanit 300, 500 and 600, League Spartan 600, and Open Sans 400 and 600.
- The fonts partial has a strict locals comment.
### Removed
- The Kanit override of `--whose-font-display`.
- The brand `h1` rule, because `whose-components` already sets the display font on `h1` to `h6`.
### Fixed
- Headings no longer get a fake bold Kanit 600. Labels and buttons no longer get 400 when they ask for 500.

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

[Unreleased]: https://github.com/launchdhq/brand/compare/v0.5.1...HEAD
[0.5.1]: https://github.com/launchdhq/brand/compare/v0.5.0...v0.5.1
[0.5.0]: https://github.com/launchdhq/brand/compare/v0.4.2...v0.5.0
[0.4.2]: https://github.com/launchdhq/brand/compare/v0.4.1...v0.4.2
[0.4.1]: https://github.com/launchdhq/brand/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/launchdhq/brand/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/launchdhq/brand/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/launchdhq/brand/compare/v0.1.3...v0.2.0
[0.1.3]: https://github.com/launchdhq/brand/compare/v0.1.2...v0.1.3
[0.1.2]: https://github.com/launchdhq/brand/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/launchdhq/brand/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/launchdhq/brand/releases/tag/v0.1.0
