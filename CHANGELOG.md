# Changelog

## [Unreleased] — from 0dbbcd3 to 15e6892 (2026-11-29)

### Added
- The login screen now shows the site title as a heading when no logo has been uploaded, so the page is never left without branding.
- Login/MFA screens with several methods now display as tabs. The tab matching the URL hash is shown first. If there is none, the first tab with a message is shown. Otherwise the first tab is shown. The active tab is highlighted and kept in the URL.
- The CMS colour fields now show the default colour for each setting as a hint.
- New derived colours (lighter shades of the box and button colours) are used for tab and form backgrounds.
- Visible keyboard focus styles for inputs, buttons and links, to improve accessibility.
- New `enable_dark_mode` config option for the login forms, set to `false` by default. Dark-mode colour handling for text and inputs was also added.
- The uploaded login logo is now "owned" by the site settings, so it is published together with them.

### Changed
- The login screen has been restyled. It has a wider form box, a top-aligned layout, styled tabs, and buttons, messages, headings and secondary buttons that follow the configured colours. Stacked submit buttons now have space between them.
- Colour fields in the CMS are now split into three groups instead of one long row. The two hover colour fields now have distinct labels ("Hover Button Color" and "Hover Button Text Color"). Previously both were labelled "Hover Button Text Color".
- Colour database columns were widened from 7 to 8 characters, which allows colour values that include transparency.
- The site config extension now extends `Extension` instead of `DataExtension`, which is the standard approach for Silverstripe 5.
- The footer content now renders from a different template (`SilverStripeLogo.ss`) that also holds the tab script.
- Dependency constraints were aligned with Silverstripe 5.

### Removed
- The `bin` entries for the npm build and watch scripts were removed from `composer.json`.
- The old `AppFooter.ss` template was removed. Its content moved to `SilverStripeLogo.ss`.
- The custom `Security_login` and `Security_lostpassword` templates were renamed to `*_NOT_IN_USE`, so they are no longer applied.

### Fixed
- The logo link now wraps either the logo or the title, so the link always works.
- The two hover colour fields no longer share a label.
- Spacing between buttons and sizing on larger screens were improved.

### Dependencies
- `tractorcow/silverstripe-colorpicker`: constraint raised from `^4` to `^4.2`.
- `sunnysideup/sswebpack_engine_only` (dev): `dev-master` -> `5.x-dev`.
- No major version bumps.

### ⚠️ Review carefully
- **Database change:** the colour columns changed from `Varchar(7)` to `Varchar(8)`. `dev/build` is needed on deploy. The change is non-destructive.
- **Public API change:** `SiteConfigExtension` now extends `Extension` instead of `DataExtension`. Any code that relied on the old parent class may be affected.
- **Removed `bin` scripts:** any build or deploy tooling that calls `sake-npm-build-branded-login-screen.sh` or `sake-npm-watch-branded-login-screen.sh` will break.
- **Template changes:** `AppFooter.ss` was removed and the `Security_login` and `Security_lostpassword` templates were renamed. Projects overriding or relying on these templates may see different output. The footer now relies on `SilverStripeLogo.ss`.
- **Config:** the new `enable_dark_mode: false` setting changes login-form behaviour if it was previously on by default.
- Pincode login was added and then moved to a separate module within this range, so it has no net effect here.
