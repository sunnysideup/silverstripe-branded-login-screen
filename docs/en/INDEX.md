Customization is done in the Login Screen Settings tab of the Site Config settings.

## Outstanding issues (Silverstripe 6 review)

- composer.json / src/SiteConfigExtension.php: `tractorcow/silverstripe-colorpicker` (ColorField) has no Silverstripe 6 compatible release (latest 4.2.1 supports ^4 || ^5); the class is missing so the SiteConfig CMS fields will fatal. Replace ColorField (e.g. with a TextField/custom colour input) or wait for a release. Severity: major.
