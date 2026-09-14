<style>
:root {
    <% if $SiteConfig.LoginScreenBackgroundColor %>--color-page-background: #$SiteConfig.LoginScreenBackgroundColor;<% end_if %>
    <% if $SiteConfig.LoginScreenBoxColor %>--color-form-background: #$SiteConfig.LoginScreenBoxColor;<% end_if %>
    <% if $SiteConfig.LoginScreenBoxColor %>--color-form-background-lighter: #{$SiteConfig.LoginScreenBoxColor}33;<% end_if %>
    <% if $SiteConfig.LoginScreenTextColor %>--color-form-text: #$SiteConfig.LoginScreenTextColor;<% end_if %>
    <% if $SiteConfig.LoginScreenLinkColor %>--color-link-primary: #$SiteConfig.LoginScreenLinkColor;<% end_if %>
    <% if $SiteConfig.LoginScreenButtonColor %>--color-button-primary-background: #$SiteConfig.LoginScreenButtonColor;<% end_if %>
    <% if $SiteConfig.LoginScreenButtonColor %>--color-button-primary-background-lighter: #{$SiteConfig.LoginScreenButtonColor}33;<% end_if %>
    <% if $SiteConfig.LoginScreenButtonColor %>--color-button-primary-background-lightest: #{$SiteConfig.LoginScreenButtonColor}11;<% end_if %>
    <% if $SiteConfig.LoginScreenButtonHoverColor %>--color-button-primary-hover-background: #$SiteConfig.LoginScreenButtonHoverColor;<% end_if %>
    <% if $SiteConfig.LoginScreenButtonTextColor %>--color-button-primary-text: #$SiteConfig.LoginScreenButtonTextColor;<% end_if %>
    <% if $SiteConfig.LoginScreenButtonTextHoverColor %>--color-button-primary-hover-text: #$SiteConfig.LoginScreenButtonTextHoverColor;<% end_if %>
}

body {
    display: flex;
    justify-content: flex-start;
    padding-top: 10vh;
    display: flex;
    flex-direction: column;
    align-content: center;
    flex-wrap: nowrap;
    align-items: center;
}
.input.text {
    background: #fff!important;
    color: #333!important;
}



main.login-form {
    width: 550px;
    max-width: 100%;
    .message {
        padding: 1rem 0;
        margin-bottom: 1rem;
        font-weight: bold;
        color: var(--color-form-text);
    }
    h1, h2 {
        color: var(--color-form-text)!important;
        padding-bottom: 1rem;
        text-align: center;
        width: 100%;
    }
    > ul {
        list-style: none;
        padding: 0;
        display: flex;
        gap: 1rem;
        justify-content: flex-start;
        margin-bottom: 0rem;
        border-bottom: 2px solid var(--color-button-primary-background);
        padding-left: 0.5rem;
        padding-right: 0.5rem;
        padding-bottom: 0px;
        > li {
            text-align: center;
            > a {
                text-decoration: none;
                padding: 0.5rem 1rem;
                border-radius: 4px;
                display: inline-block;
                width: 100%;
                border-bottom-left-radius: 0;
                border-bottom-right-radius: 0;
                color: var(--color-form-text);
                background: var(--color-button-primary-background-lightest);
            }
            > a:hover {
                background: var(--color-button-primary-hover-background);
                text-decoration: none;
                color: var(--color-button-primary-hover-text);
            }
            > a.active {
                background: var(--color-button-primary-background);
                color: var(--color-button-primary-text);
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
    p {
        max-width: var(--sizing-content-width);
        margin-left: auto;
        margin-right: auto;
    }
    form {
        max-width: var(--sizing-content-width);
        margin-left: auto;
        margin-right: auto;
        .field {
            .description {
                color: var(--color-form-text);
            }
        }
        label {
            color: var(--color-form-text);
        }
    }
    .login-form__content,
    form {
        margin-left: auto;
        margin-right: auto;
    }
    button,
    input[type=submit] {
        background: var(--color-button-primary-background)!important;
        color: var(--color-button-primary-text)!important;
    }
    button:hover,
    input[type=submit]:hover {
        background: var(--color-button-primary-hover-background)!important;
        text-decoration: none!important;
        color: var(--color-button-primary-hover-text)!important;
    }
    .btn-secondary {
        background: transparent!important;
        color: var(--color-button-primary-background)!important;
        opacity: 0.7!important;
    }
    .btn-secondary:hover {
        opacity: 1!important;
    }
    .mfa-feature-list-item__description {
        margin-left: 0;
    }
    .mfa-register-backup-codes__container {
        p {
            margin-left: 0;
            margin-right: 0;
        }
    }
    .mfa-register-backup-codes__container {
        width: fit-content;
        margin-left: auto;
        margin-right: auto;
    }
}


body.dark-mode-enabled {
    background-color: #000;
    main.login-form  {
        * {
            color: var(--color-form-text);
        }
        input {
            color: #fff;
        }
    }
}

@media (width >= 756px) {
    main.login-form {
        width: fit-content;
    }
}


</style>

<p>
    <a href="/">
    <% if $SiteConfig.LoginScreenLogo %>
        <img src="$SiteConfig.LoginScreenLogo.URL" alt="Logo" width="240">
    <% else %>
        <h1>$SiteConfig.Title</h1>
    <% end_if %>
    </a>
</p>

