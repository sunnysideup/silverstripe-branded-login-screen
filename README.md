# Silverstripe CMS Branded Login Screen

[![Build Status](https://travis-ci.org/sunnysideup/silverstripe-branded-login-screen.svg?branch=master)](https://travis-ci.org/sunnysideup/silverstripe-branded-login-screen)
[![Scrutinizer Code Quality](https://scrutinizer-ci.com/g/sunnysideup/silverstripe-branded-login-screen/badges/quality-score.png?b=master)](https://scrutinizer-ci.com/g/sunnysideup/silverstripe-branded-login-screen/?branch=master)
[![codecov.io](https://codecov.io/github/sunnysideup/silverstripe-branded-login-screen/coverage.svg?branch=master)](https://codecov.io/github/sunnysideup/silverstripe-branded-login-screen?branch=master)

[![Latest Stable Version](https://poser.pugx.org/sunnysideup/branded-login-screen/version)](https://packagist.org/packages/sunnysideup/branded-login-screen)
[![License](https://poser.pugx.org/sunnysideup/branded-login-screen/license)](https://packagist.org/packages/sunnysideup/branded-login-screen)
[![Monthly Downloads](https://poser.pugx.org/sunnysideup/branded-login-screen/d/monthly)](https://packagist.org/packages/sunnysideup/branded-login-screen)

## TL;DR

Customization is done in the Login Screen Settings tab of the Site Config settings.

### Outstanding issues (Silverstripe 6 review)

- composer.json / src/SiteConfigExtension.php: `tractorcow/silverstripe-colorpicker` (ColorField) has no Silverstripe 6 compatible release (latest 4.2.1 supports ^4 || ^5); the class is missing so the SiteConfig CMS fields will fatal. Replace ColorField (e.g. with a TextField/custom colour input) or wait for a release. Severity: major.

## Requirements

See [composer.json](composer.json) for details.

### Suggested modules

See [composer.json](composer.json) for details.

## Installation

```shell
composer require sunnysideup/branded-login-screen
```

### Configuration

In the `_config` folder you will find the `branded-login-screen.yml.example`
file that shows options for the configuration of this module.

We recommend that you:

1. copy these `branded-login-screen.yml.example` files into your
   `app/_config` folder (where available - otherwise search for `private static $` in the module to see what can be configured)
2. remove the .example extension,
3. delete the lines you do not care about, and
4. adjust the configurations that you would like to use.

## Contributing

We welcome any contributions.
See [CONTRIBUTING.md](CONTRIBUTING.md) for more details.

## Paid assistance

You can pay us to create an improved / adapted version of this module for your own projects.
Please contact us if you like to find out more: [www.sunnysideup.co.nz](https://www.sunnysideup.co.nz).
For example, we can write tests for this module.

## Author

Sunny Side Up Ltd.

## Looking for Silverstripe Modules?

To find other modules, please visit [ssmods.com](https://ssmods.com/).
