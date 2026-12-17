<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('username'); section>
  <#if section = "header">
    ${msg("westyxResetTitle")}
  <#elseif section = "subtitle">
    ${msg("westyxResetSubtitle")}
  <#elseif section = "form">
    <#assign hasError = messagesPerField.existsError('username')>
    <form id="kc-reset-password-form" class="kc-form" action="${url.loginAction}" method="post" data-disable-on-submit="true">
      <div class="kc-field">
        <label class="kc-label" for="username">
          <#if realm.loginWithEmailAllowed && !realm.registrationEmailAsUsername>${msg("usernameOrEmail")}
          <#elseif realm.loginWithEmailAllowed>${msg("email")}
          <#else>${msg("username")}
          </#if>
        </label>
        <input class="kc-input<#if hasError> is-error</#if>"
               type="text" id="username" name="username"
               value="${(auth.attemptedUsername!'')}"
               autocomplete="email"
               aria-invalid="<#if hasError>true</#if>"
               dir="ltr" autofocus/>
        <#if hasError>
          <span id="input-error-username" class="kc-field-err" aria-live="polite">${kcSanitize(messagesPerField.get('username'))?no_esc}</span>
        </#if>
      </div>

      <button type="submit" class="kc-btn kc-btn-primary">${msg("westyxSendResetLink")}</button>

      <div class="kc-options kc-options-center">
        <a href="${url.loginUrl}" class="kc-link">${msg("westyxBackToSignIn")}</a>
      </div>
    </form>
  </#if>
</@layout.registrationLayout>
