<style>
:root {
    /* Defaults */
    --color-page-background: #f7f8fa;
    --color-form-background: #fff;
    --color-form-text: #000;
    --color-link-primary: #0071c4;
    --color-button-primary-background: #008a00;
    --color-button-primary-hover-background: #006400;
    --color-button-primary-text: #efefef;
    --color-button-primary-hover-text: #fff;

    /* CMS overrides */
    <% with $SiteConfig %>
    <% if $LoginScreenBackgroundColor %>--color-page-background: #{$LoginScreenBackgroundColor};<% end_if %>
    <% if $LoginScreenBoxColor %>--color-form-background: #{$LoginScreenBoxColor};<% end_if %>
    <% if $LoginScreenTextColor %>--color-form-text: #{$LoginScreenTextColor};<% end_if %>
    <% if $LoginScreenLinkColor %>--color-link-primary: #{$LoginScreenLinkColor};<% end_if %>
    <% if $LoginScreenButtonColor %>--color-button-primary-background: #{$LoginScreenButtonColor};<% end_if %>
    <% if $LoginScreenButtonHoverColor %>--color-button-primary-hover-background: #{$LoginScreenButtonHoverColor};<% end_if %>
    <% if $LoginScreenButtonTextColor %>--color-button-primary-text: #{$LoginScreenButtonTextColor};<% end_if %>
    <% if $LoginScreenButtonTextHoverColor %>--color-button-primary-hover-text: #{$LoginScreenButtonTextHoverColor};<% end_if %>
    <% end_with %>

    /* Derived tints (follow whatever the button colour ends up being) */
    --color-button-primary-background-lighter: color-mix(in srgb, var(--color-button-primary-background) 20%, transparent);
    --color-button-primary-background-lightest: color-mix(in srgb, var(--color-button-primary-background) 7%, transparent);
}

body {
    display: flex;
    flex-direction: column;
    align-items: center;
    padding-top: 10vh;
    background-color: var(--color-page-background);
}

a {
    color: var(--color-link-primary);
}

.login-logo {
    margin-block: 1rem;
    text-align: center;
}

main.login-form {
    width: 550px;
    max-width: 100%;
    background-color: var(--color-form-background);
    color: var(--color-form-text);

    h1,
    h2 {
        width: 100%;
        padding-bottom: 1rem;
        text-align: center;
        color: var(--color-form-text) !important;
    }

    .message {
        padding: 1rem 0;
        margin-bottom: 1rem;
        font-weight: bold;
    }

    .message.error {
        color: red !important;
    }

    .message,
    .field .description,
    .field label {
        color: var(--color-form-text);
    }

    p,
    form {
        max-width: var(--sizing-content-width);
        margin-inline: auto;
    }

    .login-form__content {
        margin-inline: auto;
    }

    /* Tabs */
    > ul {
        display: flex;
        gap: 1rem;
        margin: 0;
        padding: 0 0.5rem;
        list-style: none;
        border-bottom: 2px solid var(--color-button-primary-background);

        > li {
            text-align: center;

            > a {
                display: block;
                padding: 0.5rem 1rem;
                border-radius: 4px 4px 0 0;
                text-decoration: none;
                color: var(--color-form-text);
                background: var(--color-button-primary-background-lightest);

                &:hover {
                    color: var(--color-button-primary-hover-text);
                    background: var(--color-button-primary-hover-background);
                }

                &.active {
                    color: var(--color-button-primary-text);
                    background: var(--color-button-primary-background);
                }
            }
        }
    }

    > .form-tab {
        padding: 1rem;
        border: 2px solid var(--color-button-primary-background);
        border-top: none;
        border-radius: 0 0 8px 8px;
        background: var(--color-button-primary-background-lighter);

        > h3:first-child {
            display: none;
        }
    }

    /* Fields */
    .field {
        input.text {
            color: #333 !important;
            background: #fff !important;
        }

        input.checkbox {
            width: 20px;
            height: 20px;
            accent-color: var(--color-button-primary-background);
            cursor: pointer;
        }
    }

    /* Buttons */
    button,
    input[type="submit"] {
        color: var(--color-button-primary-text) !important;
        background: var(--color-button-primary-background) !important;

        &:hover {
            color: var(--color-button-primary-hover-text) !important;
            background: var(--color-button-primary-hover-background) !important;
            text-decoration: none !important;
        }
    }

    /* clear keyboard focus indicator */
    input:not([type=submit]):not([type=checkbox]):not([type=radio]):focus,
    select:focus,
    textarea:focus,
    .form-control:focus {
        outline: 3px solid var(--color-button-primary-background, #0071C4)!important;
        outline-offset: 1px;
        border-color: var(--color-button-primary-background, #0071C4)!important;
        box-shadow: 0 0 0 4px var(--color-button-primary-background-lighter, rgba(0, 113, 196, 0.2))!important;
    }
    input[type=checkbox]:focus-visible,
    input[type=radio]:focus-visible,
    button:focus-visible,
    input[type=submit]:focus-visible,
    a:focus-visible,
    [tabindex]:focus-visible {
        outline: 3px solid var(--color-button-primary-background, #0071C4)!important;
        outline-offset: 3px!important;
        box-shadow: none;
    }

    .btn-secondary {
        color: var(--color-button-primary-background) !important;
        background: transparent !important;
        opacity: 0.7 !important;

        &:hover {
            opacity: 1 !important;
        }
    }

    /* MFA */
    .mfa-feature-list-item__description {
        margin-left: 0;
    }

    .mfa-register-backup-codes__container {
        width: fit-content;
        margin-inline: auto;

        p {
            margin-inline: 0;
        }
    }
    input[type=submit] + input[type=submit] {
        margin-top: 1rem;
    }
}

@media (width >= 756px) {
    main.login-form {
        width: fit-content;
    }
}

/* Dark mode */
body.dark-mode-enabled {
    background-color: #000;

    main.login-form {
        * {
            color: var(--color-form-text);
        }


        .field input.text {
            color: #fff !important;
            background: #333 !important;
        }
    }
}
</style>

<header class="login-logo">
    <a href="/">
        <% if $SiteConfig.LoginScreenLogo %>
            <img src="$SiteConfig.LoginScreenLogo.URL" alt="$SiteConfig.Title.ATT" width="240">
        <% else %>
            <h1>$SiteConfig.Title</h1>
        <% end_if %>
    </a>
</header>
