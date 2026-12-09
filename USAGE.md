# The two looks

The Launchd brand has two looks.

- **Marketing look (`site`):** large Kanit headlines (`font-headline`), navy bands, one yellow highlight for each section.
- **Quiet look (`hub`, every screen after sign-in):** League Spartan for the page title and the app headings. Body text in Open Sans. Navy only for the main button. No yellow. Status colors are the `whose-components` defaults.
- **Sign-in and sign-up (`hub`):** a navy marketing panel with a Kanit headline (`font-headline`) and one yellow highlight, next to the quiet form. On a phone, the panel sits above the form. This panel is the only yellow in `hub`.
- **Confirm email, forgot password and reset password (`hub`):** the quiet form, with the logo above the card and no panel.

# Fonts

- Kanit is only for marketing headlines and the sign-in panel. Use `font-headline`.
- League Spartan is for the page titles and the app headings. `whose-components` sets it on `h1` to `h6`, so an app heading needs no font class.
- Open Sans is for all other text. It loads in 400 and 600 only, so use `font-normal` or `font-semibold`.
- A block has a secondary headline or a lead, never both. A secondary headline is Kanit Light (`font-headline font-light`). A lead is `text-lg` body text.
