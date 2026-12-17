<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=true; section>
  <#if section = "header">
    ${kcSanitize(msg("webauthn-error-title"))?no_esc}
  <#elseif section = "subtitle">
    ${msg("westyxWebAuthnErrorSubtitle")}
  <#elseif section = "form">
    <div class="kc-form">
      <form id="kc-error-credential-form" action="${url.loginAction}" method="post">
        <input type="hidden" id="executionValue" name="authenticationExecution"/>
        <input type="hidden" id="isSetRetry" name="isSetRetry"/>
      </form>

      <button type="button" id="kc-try-again" data-execution="${execution}" class="kc-btn kc-btn-primary">${kcSanitize(msg("doTryAgain"))?no_esc}</button>

      <#if isAppInitiatedAction??>
        <form action="${url.loginAction}" id="kc-webauthn-settings-form" method="post" class="kc-options kc-options-center">
          <button type="submit" id="cancelWebAuthnAIA" name="cancel-aia" value="true" class="kc-link">${msg("doCancel")}</button>
        </form>
      </#if>
    </div>
  </#if>
</@layout.registrationLayout>
