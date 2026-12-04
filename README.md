# Launchd brand

`launchd-brand` is a Rails engine. It gives a Rails app the Launchd brand: the brand colors in light and dark mode, the Kanit and Source Sans 3 fonts, and the SVG logos.

## What the gem holds

- `app/assets/tailwind/launchd_brand/engine.css`: the 11 brand color roles, the 2 font roles, and the 3 Launchd colors, in light and dark mode. It also sets `h1` to the display font.
- 4 SVG logos: `launchd_brand/logo-black.svg`, `launchd_brand/logo-white.svg`, `launchd_brand/icon-black.svg` and `launchd_brand/icon-white.svg`.
- The partial `launchd_brand/fonts`: 2 preconnect links and the Google Fonts link for Kanit and Source Sans 3.
- The Tailwind colors `highlight`, `on-highlight` and `lavender`.

The gem holds no component and no other Ruby logic. The success, error and warning colors, the backdrop and the radius keep the `whose-components` defaults.

## Install

Add the gem to your app's `Gemfile`:

```ruby
gem "launchd-brand", github: "launchdhq/brand", tag: "v0.1.3"
```

Run `bundle install`.

## Use

Import the built CSS in `app/assets/tailwind/application.css`, after `whose_components.css`:

```css
@import "../builds/tailwind/whose_components.css";
@import "../builds/tailwind/launchd_brand.css";
```

Render the fonts partial in your layout head:

```erb
<%= render "launchd_brand/fonts" %>
```

Run `bin/rails tailwindcss:build` to build the CSS files.

Read `USAGE.md` for the rules of the two looks.

## Release

Give a pull request one of the labels `major`, `minor` or `patch`. When it merges, the PR to Release workflow runs `bin/bump`, moves the changes into `CHANGELOG.md`, tags the new version and makes a GitHub Release. A pull request with no release label only adds its changes under `[Unreleased]`.

Write the changes under the headings of the pull request description, not in `CHANGELOG.md`.
