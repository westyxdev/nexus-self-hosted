<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('username','password') displayInfo=(realm.password && realm.registrationAllowed && !registrationDisabled??); section>
  <#if section = "header">
    ${msg("westyxSignInTitle")}
  <#elseif section = "subtitle">
    ${msg("westyxSignInSubtitle")}
  <#elseif section = "form">
    <#assign hasError = messagesPerField.existsError('username','password')>
    <#if realm.password>
      <form class="kc-form" id="kc-form-login" action="${url.loginAction}" method="post" autocomplete="on" data-disable-on-submit="true">
        <#if !usernameHidden??>
          <div class="kc-field">
            <label class="kc-label" for="username">
              <#if !realm.loginWithEmailAllowed>${msg("username")}
              <#elseif !realm.registrationEmailAsUsername>${msg("usernameOrEmail")}
              <#else>${msg("email")}
              </#if>
            </label>
            <input class="kc-input<#if hasError> is-error</#if>"
                   type="text" id="username" name="username" tabindex="1"
                   value="${(login.username!'')}"
                   autocomplete="${(enableWebAuthnConditionalUI?has_content)?then('username webauthn', 'username')}"
                   aria-invalid="<#if hasError>true</#if>"
                   dir="ltr" autofocus/>
          </div>
        </#if>

        <div class="kc-field">
          <label class="kc-label" for="password">${msg("password")}</label>
          <div class="kc-input-wrap">
            <input class="kc-input has-toggle<#if hasError> is-error</#if>"
                   type="password" id="password" name="password" tabindex="2"
                   autocomplete="current-password"
                   aria-invalid="<#if hasError>true</#if>"
                   dir="ltr"/>
            <@layout.eye/>
          </div>
          <#if hasError>
            <span id="input-error" class="kc-field-err" aria-live="polite">${kcSanitize(messagesPerField.getFirstError('username','password'))?no_esc}</span>
          </#if>
        </div>

        <#if (realm.rememberMe && !usernameHidden??) || realm.resetPasswordAllowed>
          <div class="kc-options<#if !(realm.rememberMe && !usernameHidden??)> kc-options-end</#if>">
            <#if realm.rememberMe && !usernameHidden??>
              <@layout.toggle id="rememberMe" name="rememberMe" label=msg("rememberMe") checked=login.rememberMe?? tabindex="3"/>
            </#if>
            <#if realm.resetPasswordAllowed>
              <a href="${url.loginResetCredentialsUrl}" class="kc-link" tabindex="4">${msg("doForgotPassword")}</a>
            </#if>
          </div>
        </#if>

        <#if auth.selectedCredential?has_content>
          <input type="hidden" name="credentialId" value="${auth.selectedCredential}"/>
        </#if>

        <button type="submit" name="login" id="kc-login" class="kc-btn kc-btn-primary" tabindex="5">${msg("doLogIn")}</button>
      </form>
    </#if>
  <#elseif section = "socialProviders">
    <#assign hasPasskey = enableWebAuthnConditionalUI?has_content>
    <#assign hasSocial = realm.password && social?? && social.providers?has_content>
    <#if hasPasskey || hasSocial>
      <div class="kc-alternatives">
        <div class="kc-divider"><span>${msg("westyxOr")}</span></div>

        <#if hasPasskey>
          <form id="webauth" action="${url.loginAction}" method="post">
            <input type="hidden" id="clientDataJSON" name="clientDataJSON"/>
            <input type="hidden" id="authenticatorData" name="authenticatorData"/>
            <input type="hidden" id="signature" name="signature"/>
            <input type="hidden" id="credentialId" name="credentialId"/>
            <input type="hidden" id="userHandle" name="userHandle"/>
            <input type="hidden" id="error" name="error"/>
          </form>
          <#if authenticators??>
            <form id="authn_select">
              <#list authenticators.authenticators as authenticator>
                <input type="hidden" name="authn_use_chk" value="${authenticator.credentialId}"/>
              </#list>
            </form>
          </#if>
          <script type="module">
            <#outputformat "JavaScript">
            import { authenticateByWebAuthn } from "${url.resourcesPath}/js/webauthnAuthenticate.js";
            import { initAuthenticate } from "${url.resourcesPath}/js/passkeysConditionalAuth.js";

            const args = {
              isUserIdentified: ${isUserIdentified},
              challenge: ${challenge?c},
              userVerification: ${userVerification?c},
              rpId: ${rpId?c},
              createTimeout: ${createTimeout?c}
            };

            document.addEventListener("DOMContentLoaded", () => initAuthenticate({ errmsg: ${msg("passkey-unsupported-browser-text")?c}, ...args }));
            const authButton = document.getElementById("authenticateWebAuthnButton");
            if (authButton) {
              authButton.addEventListener("click", (event) => {
                event.preventDefault();
                authenticateByWebAuthn({ errmsg: ${msg("webauthn-unsupported-browser-text")?c}, ...args });
              }, { once: true });
            }
            </#outputformat>
          </script>
          <a id="authenticateWebAuthnButton" href="#" class="kc-btn kc-btn-ghost">
            <@layout.keyIcon/>
            <span>${msg("westyxSignInWithPasskey")}</span>
          </a>
        </#if>

        <#if hasSocial>
          <div class="kc-providers">
            <#list social.providers as p>
              <a id="social-${p.alias}" href="${p.loginUrl}" class="kc-btn kc-btn-ghost">
                <@layout.providerIcon alias=p.alias/>
                <span>${p.displayName!p.alias}</span>
              </a>
            </#list>
          </div>
        </#if>
      </div>
    </#if>
  <#elseif section = "info">
    <#if realm.password && realm.registrationAllowed && !registrationDisabled??>
      <div class="kc-options kc-options-center">
        <a href="${url.registrationUrl}" class="kc-link kc-link-muted">${msg("noAccount")} <strong>${msg("doRegister")}</strong></a>
      </div>
    </#if>
  <#elseif section = "footnote">
    ${msg("westyxInvitePrefix")}
  </#if>
</@layout.registrationLayout>
