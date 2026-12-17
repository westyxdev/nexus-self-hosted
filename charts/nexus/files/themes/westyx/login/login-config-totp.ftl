<#import "template.ftl" as layout>
<@layout.registrationLayout displayRequiredFields=false displayMessage=!messagesPerField.existsError('totp','userLabel'); section>
  <#if section = "header">
    ${msg("westyxSetupTotpTitle")}
  <#elseif section = "subtitle">
    ${msg("westyxSetupTotpSubtitle")}
  <#elseif section = "form">
    <#assign totpErr = messagesPerField.existsError('totp')>
    <#assign labelErr = messagesPerField.existsError('userLabel')>

    <div class="kc-qr-block">
      <div class="kc-qr-frame">
        <img id="kc-totp-secret-qr-code" src="data:image/png;base64,${totp.totpSecretQrCode}" alt="${msg('loginTotpScanBarcode')}" width="174" height="174"/>
      </div>
      <p class="kc-qr-hint">${msg("westyxCantScan")}</p>
      <div class="kc-secret-row">
        <code id="kc-totp-secret-key" class="kc-secret-code">${totp.totpSecretEncoded}</code>
        <button type="button" class="kc-copy-btn" id="kc-copy-secret" data-secret="${totp.totpSecret}" title="${msg('copyToClipboard')!'Copy to clipboard'}">
          <span class="kc-copy-label">${msg("westyxCopy")}</span>
        </button>
      </div>
    </div>

    <form id="kc-totp-settings-form" class="kc-form" action="${url.loginAction}" method="post" data-disable-on-submit="true">
      <#-- Preserved from Keycloak base: UpdateTotp validates the code against this hidden field. -->
      <input type="hidden" id="totpSecret" name="totpSecret" value="${totp.totpSecret}"/>
      <#if mode??><input type="hidden" id="mode" name="mode" value="${mode}"/></#if>

      <div class="kc-field">
        <label class="kc-label" for="totp">${msg("authenticatorCode")}</label>
        <input class="kc-input kc-otp-input<#if totpErr> is-error</#if>"
               type="text" id="totp" name="totp" data-otp-input="true"
               inputmode="numeric" maxlength="10" autocomplete="one-time-code"
               placeholder="000 000" aria-invalid="<#if totpErr>true</#if>"
               dir="ltr" autofocus/>
        <#if totpErr>
          <span id="input-error-otp-code" class="kc-field-err" aria-live="polite">${kcSanitize(messagesPerField.get('totp'))?no_esc}</span>
        </#if>
      </div>

      <#-- Shown only when at least one OTP credential already exists, matching Keycloak's requirement rule. -->
      <#if totp.otpCredentials?has_content && totp.otpCredentials?size gte 1>
        <div class="kc-field">
          <label class="kc-label" for="userLabel">${msg("loginTotpDeviceName")}<span class="kc-label-req" aria-hidden="true">*</span></label>
          <input class="kc-input<#if labelErr> is-error</#if>"
                 type="text" id="userLabel" name="userLabel" autocomplete="off"
                 aria-invalid="<#if labelErr>true</#if>" dir="ltr"/>
          <#if labelErr>
            <span id="input-error-otp-label" class="kc-field-err" aria-live="polite">${kcSanitize(messagesPerField.get('userLabel'))?no_esc}</span>
          </#if>
        </div>
      </#if>

      <button type="submit" id="saveTOTPBtn" class="kc-btn kc-btn-primary">${msg("westyxFinishSetup")}</button>

      <#if isAppInitiatedAction??>
        <div class="kc-options kc-options-center">
          <button type="submit" id="cancelTOTPBtn" name="cancel-aia" value="true" class="kc-link" formnovalidate>${msg("doCancel")}</button>
        </div>
      <#elseif url.loginRestartFlowUrl?has_content>
        <div class="kc-options kc-options-center">
          <a href="${url.loginRestartFlowUrl}" class="kc-link">${msg("doCancel")}</a>
        </div>
      </#if>
    </form>
  </#if>
</@layout.registrationLayout>
