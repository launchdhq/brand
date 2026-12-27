# The two looks

The Launchd brand has two looks.

- **Marketing look (`site`):** large headlines (`font-headline`), navy bands, one yellow highlight for each section.
- **Quiet look (`hub`, every screen after sign-in):** semibold page titles and app headings. Navy only for the main button. No yellow. Status colors are the `whose-components` defaults.
- **Sign-in and sign-up (`hub`):** a navy marketing panel with a headline (`font-headline`) and one yellow highlight, next to the quiet form. On a phone, the panel sits above the form. This panel is the only yellow in `hub`.
- **Confirm email, forgot password and reset password (`hub`):** the quiet form, with the logo above the card and no panel.

# Dark mode

- A page, a card, a table header and a border are grey or almost black, with no color tint. Navy bands and the sign-in panel are also grey in dark mode.
- Small parts keep a brand color: the main and secondary buttons, links, focus outlines, accent badges and the yellow highlight.

# Fonts

- Schibsted Grotesk is the only font. It loads in the weights 400 to 800.
- Body text is 400 (`font-normal`). Labels and buttons are 600 (`font-semibold`). An app heading is 600, because `whose-components` sets `font-semibold` on `h1` to `h3`. A marketing headline (`font-headline`) is 700 (`font-bold`).
- `whose-components` sets Schibsted Grotesk on `h1` to `h6`, so an app heading needs no font class.
- Use `font-headline` for marketing headlines and the sign-in panel. It is the same family.
- A block has a secondary headline or a lead, never both. A secondary headline is `font-headline font-normal`. A lead is `text-lg` body text.
