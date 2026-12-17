<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('password','password-confirm'); section>
  <#if section = "header">
    ${msg("westyxUpdatePasswordTitle")}
  <#elseif section = "subtitle">
    ${msg("westyxUpdatePasswordSubtitle")}
  <#elseif section = "form">
    <form id="kc-passwd-update-form" class="kc-form" action="${url.loginAction}" method="post" data-disable-on-submit="true">
      <div class="kc-field-group">
        <div class="kc-field">
          <label class="kc-label" for="password-new">${msg("passwordNew")}</label>
          <div class="kc-input-wrap">
            <input class="kc-input has-toggle<#if messagesPerField.existsError('password','password-confirm')> is-error</#if>"
                   type="password" id="password-new" name="password-new"
                   autocomplete="new-password" data-password-strength="kc-pw-strength"
                   aria-invalid="<#if messagesPerField.existsError('password','password-confirm')>true</#if>"
                   dir="ltr" autofocus/>
            <@layout.eye/>
          </div>
          <#if messagesPerField.existsError('password')>
            <span id="input-error-password" class="kc-field-err" aria-live="polite">${kcSanitize(messagesPerField.get('password'))?no_esc}</span>
          </#if>
        </div>
        <@layout.passwordStrength id="kc-pw-strength"/>
      </div>

      <div class="kc-field">
        <label class="kc-label" for="password-confirm">${msg("passwordConfirm")}</label>
        <div class="kc-input-wrap">
          <input class="kc-input has-toggle<#if messagesPerField.existsError('password-confirm')> is-error</#if>"
                 type="password" id="password-confirm" name="password-confirm"
                 autocomplete="new-password"
                 aria-invalid="<#if messagesPerField.existsError('password-confirm')>true</#if>" dir="ltr"/>
          <@layout.eye/>
        </div>
        <#if messagesPerField.existsError('password-confirm')>
          <span id="input-error-password-confirm" class="kc-field-err" aria-live="polite">${kcSanitize(messagesPerField.get('password-confirm'))?no_esc}</span>
        </#if>
      </div>

      <#if !isAppInitiatedAction??>
        <div class="kc-options">
          <@layout.toggle id="logout-sessions" name="logout-sessions" label=msg("westyxLogoutOtherDevices") checked=false/>
        </div>
      </#if>

      <button type="submit" name="login" class="kc-btn kc-btn-primary">${msg("westyxSavePassword")}</button>
      <#if isAppInitiatedAction??>
        <div class="kc-options kc-options-center">
          <button type="submit" name="cancel-aia" value="true" class="kc-link" formnovalidate>${msg("doCancel")}</button>
        </div>
      </#if>
    </form>
  </#if>
</@layout.registrationLayout>
