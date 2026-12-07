# Breaking changes: 5 -> main

Compared: `5` (15e6892) -> `main` (8f672a9), generated 2026-12-07.

## Summary

The `main` branch requires PHP 8.4 and Silverstripe framework 6 / admin 3, and no longer installs the colorpicker module automatically. The login screen header template was also rewritten.

## Breaking changes

### Templates

- `themes/login-forms/templates/AppHeader.ss`: the CSS and markup were rewritten.
  - The logo wrapper changed from `<p>` to `<header class="login-logo">`. The logo `alt` text is now the site title instead of "Logo". Custom CSS targeting the old markup may stop matching.
  - Built-in default colours are now always set. Previously, unset colours left the admin theme defaults in place.
  - Derived tint variables (`--color-form-background-lighter`) are no longer set. `--color-button-primary-background-lighter` and `--color-button-primary-background-lightest` are now computed with `color-mix()` (20% and 7%). Overrides or uses of `--color-form-background-lighter` will break.
  - The `body` rule `justify-content: flex-start !important` was replaced by a flex column layout. The body background now uses the page colour, and dark mode sets it to `#000`.
  - Text input styling changed to `.field input.text` with `!important` colours. Dark-mode selectors changed from `.dark-mode-enabled main.login-form ...` to `body.dark-mode-enabled main.login-form ...`.
  - The CSS uses native nesting (`&:hover`), which needs a modern browser.
  - Fix: review any theme overrides or custom CSS for the login screen.
- `Security_login_NOT_IN_USE.ss` and `Security_lostpassword_NOT_IN_USE.ss` are now fully commented out with `<%-- --%>`. They were already not in use, so this only matters if you copied them or renamed them to use them (unconfirmed).

### Configuration

- No YAML changes were found in the diff.

### Composer

- Requires PHP `^8.4`. This is new.
- `silverstripe/framework` changed from `^5.0` to `^6.0`. Sites on Silverstripe 5 cannot use this branch.
- `silverstripe/admin` changed from `^2.0` to `^3.0`.
- `tractorcow/silverstripe-colorpicker` (`^4.2`) was removed from `require` and is now only a `suggest`. It is not compatible with Silverstripe 6. The `SiteConfigExtension` `ColorField` depends on it, so the CMS colour fields may be missing or fail (unconfirmed). Fix: install a compatible colour picker, or check how the extension handles the missing module.
- Dev dependencies: `phpunit/phpunit` was removed, and `sunnysideup/sswebpack_engine_only` changed from `5.x-dev` to `^5.0-dev`. Both affect development only.
