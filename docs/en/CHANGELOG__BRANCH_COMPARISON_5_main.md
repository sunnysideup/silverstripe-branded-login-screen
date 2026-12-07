# Breaking changes: 5 -> main

Compared: `5` (15e6892) -> `main` (810071a), generated 2026-12-07.

## Summary

`main` requires PHP 8.4 and Silverstripe framework 6 / admin 3, and no longer requires the colorpicker module. The login screen header template was also rewritten.

## Breaking changes

### Templates

- `themes/login-forms/templates/AppHeader.ss` was rewritten. The CSS now uses native nesting (`&:hover`), `color-mix()` and CSS variable defaults, so older browsers may render it differently. Colour variables are now always set to defaults, and `--color-form-background-lighter` is no longer defined. The logo wrapper changed from `<p>` to `<header class="login-logo">`, and the logo `alt` text is now the site title instead of "Logo". Project CSS that targets the old markup or variables may break. Update those selectors.
- The dark-mode rules now apply to `body.dark-mode-enabled` and `.field input.text`, instead of `.dark-mode-enabled main.login-form input`. Custom overrides may need adjusting.
- `Security_login_NOT_IN_USE.ss` and `Security_lostpassword_NOT_IN_USE.ss` are now fully commented out (`<%-- --%>`). They were not in use by name, but if you copied or renamed them to use them, they will now render empty. Restore the content from branch `5`.

### Configuration

- The login screen colour fields depend on `SiteConfigExtension` and `ColorField` from `tractorcow/silverstripe-colorpicker`. That package is no longer required (see Composer). Without a Silverstripe 6-compatible version, the colour fields in the CMS may fail or be missing (unconfirmed, the PHP code is not in this diff).

### Composer

- Requires `php ^8.4`, which is new.
- `silverstripe/framework` changed from `^5.0` to `^6.0`, and `silverstripe/admin` from `^2.0` to `^3.0`. The module no longer installs on Silverstripe 5.
- `tractorcow/silverstripe-colorpicker` (`^4.2`) was removed from `require` and is now only a `suggest`. It is not yet compatible with Silverstripe 6. Projects that depend on it transitively must require it themselves.
- Dev dependencies: `phpunit/phpunit` was removed, and `sunnysideup/sswebpack_engine_only` changed from `5.x-dev` to `^5.0-dev`.
