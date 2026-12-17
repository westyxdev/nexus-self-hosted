<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('password'); section>
  <#if section = "header">
    ${msg("westyxPasswordStepTitle")}
  <#elseif section = "subtitle">
    <#if (login.username)?has_content>
      ${msg("westyxPasswordStepSubtitle")} <span class="kc-subtitle-em">${login.username}</span>
    </#if>
  <#elseif section = "form">
    <#assign hasError = messagesPerField.existsError('password')>
    <form class="kc-form" id="kc-form-login" action="${url.loginAction}" method="post" data-disable-on-submit="true">
      <div class="kc-field">
        <label class="kc-label" for="password">${msg("password")}</label>
        <div class="kc-input-wrap">
          <input class="kc-input has-toggle<#if hasError> is-error</#if>"
                 type="password" id="password" name="password" tabindex="1"
                 autocomplete="current-password"
                 aria-invalid="<#if hasError>true</#if>"
                 dir="ltr" autofocus/>
          <@layout.eye/>
        </div>
        <#if hasError>
          <span id="input-error-password" class="kc-field-err" aria-live="polite">${kcSanitize(messagesPerField.getFirstError('password'))?no_esc}</span>
        </#if>
      </div>

      <#if realm.resetPasswordAllowed>
        <div class="kc-options kc-options-end">
          <a href="${url.loginResetCredentialsUrl}" class="kc-link" tabindex="2">${msg("doForgotPassword")}</a>
        </div>
      </#if>

      <button type="submit" name="login" id="kc-login" class="kc-btn kc-btn-primary" tabindex="3">${msg("doLogIn")}</button>
    </form>
  </#if>
</@layout.registrationLayout>
