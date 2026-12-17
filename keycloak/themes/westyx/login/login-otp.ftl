<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('totp'); section>
  <#if section = "header">
    ${msg("westyxOtpTitle")}
  <#elseif section = "subtitle">
    ${msg("westyxOtpSubtitle")}
  <#elseif section = "form">
    <#assign hasError = messagesPerField.existsError('totp')>
    <form id="kc-otp-login-form" class="kc-form" action="${url.loginAction}" method="post" data-disable-on-submit="true">
      <#if otpLogin.userOtpCredentials?has_content && otpLogin.userOtpCredentials?size gt 1>
        <div class="kc-option-list">
          <#list otpLogin.userOtpCredentials as credential>
            <label class="kc-option-card" for="kc-otp-credential-${credential?index}">
              <input class="kc-sr-only" type="radio" id="kc-otp-credential-${credential?index}"
                     name="selectedCredentialId" value="${credential.id}"
                     <#if credential.id == otpLogin.selectedCredentialId>checked</#if>>
              <span class="kc-option-radio" aria-hidden="true"><span class="kc-option-radio-dot"></span></span>
              <span class="kc-option-text">
                <span class="kc-option-title">${credential.userLabel}</span>
              </span>
            </label>
          </#list>
        </div>
      </#if>

      <div class="kc-field">
        <label class="kc-label" for="otp">${msg("loginTotpOneTime")}</label>
        <input class="kc-input kc-otp-input<#if hasError> is-error</#if>"
               type="text" id="otp" name="otp" data-otp-input="true"
               inputmode="numeric" maxlength="10" autocomplete="one-time-code"
               placeholder="000 000" aria-invalid="<#if hasError>true</#if>"
               dir="ltr" autofocus/>
        <#if hasError>
          <span id="input-error-otp-code" class="kc-field-err" aria-live="polite">${kcSanitize(messagesPerField.get('totp'))?no_esc}</span>
        </#if>
      </div>

      <button type="submit" name="login" id="kc-login" class="kc-btn kc-btn-primary">${msg("westyxVerify")}</button>

      <#if url.loginRestartFlowUrl?has_content || url.loginUrl?has_content>
        <div class="kc-options kc-options-center">
          <a href="${url.loginRestartFlowUrl!url.loginUrl}" class="kc-link">${msg("westyxBackToSignIn")}</a>
        </div>
      </#if>
    </form>
  </#if>
</@layout.registrationLayout>
