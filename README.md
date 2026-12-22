# Launchd brand

`launchd-brand` is a Rails engine. It gives a Rails app the Launchd brand: the brand colors in light and dark mode, the fonts, and the SVG logos.

## Fonts

| Tailwind font | Font | Weights | Use |
|---|---|---|---|
| `font-sans` | Schibsted Grotesk | 400 to 800 | Body text (400), buttons and labels (600) |
| `font-display` | Schibsted Grotesk | 400 to 800 | App headings (600). `whose-components` sets the font on `h1` to `h6`, and `font-semibold` on `h1` to `h3`. |
| `font-headline` | Schibsted Grotesk | 400 to 800 | Marketing headlines (700, `font-bold`), the `hub` sign-in panel and secondary headlines |

All three use one family. `font-headline` keeps its name, so existing views work.

## What the gem holds

- `app/assets/tailwind/launchd_brand/engine.css`: the 15 brand color roles, the box shadow, the body and display fonts, and the 3 Launchd colors, in light and dark mode. It also adds the Tailwind font `headline`.
- 4 SVG logos: `launchd/brand/logo-black.svg`, `launchd/brand/logo-white.svg`, `launchd/brand/icon-black.svg` and `launchd/brand/icon-white.svg`.
- The partial `launchd/brand/fonts`: 2 preconnect links and the Google Fonts link for Schibsted Grotesk (400 to 800).
- The Tailwind colors `highlight`, `on-highlight` and `lavender`, and the Tailwind font `headline`.

The Ruby module is `Launchd::Brand`. The engine name is `launchd_brand`, so the Tailwind source and the built CSS file keep that name.

The gem holds no component and no other Ruby logic. The success, error and warning colors, the backdrop and the radius keep the `whose-components` defaults.

## Install

Add the gem to your app's `Gemfile`:

```ruby
gem "launchd-brand", github: "launchdhq/brand", tag: "v0.4.1"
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
<%= render "launchd/brand/fonts" %>
```

Run `bin/rails tailwindcss:build` to build the CSS files.

Read `USAGE.md` for the rules of the two looks.

## Release

Give a pull request one of the labels `major`, `minor` or `patch`. When it merges, the PR to Release workflow runs `bin/bump`, moves the changes into `CHANGELOG.md`, tags the new version and makes a GitHub Release. A pull request with no release label only adds its changes under `[Unreleased]`.

Write the changes under the headings of the pull request description, not in `CHANGELOG.md`.
