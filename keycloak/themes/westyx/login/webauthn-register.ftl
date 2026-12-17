<#import "template.ftl" as layout>
<@layout.registrationLayout; section>
  <#if section = "header">
    ${msg("westyxRegisterPasskeyTitle")}
  <#elseif section = "subtitle">
    ${msg("westyxRegisterPasskeySubtitle")}
  <#elseif section = "form">
    <div class="kc-form">
      <form id="register" action="${url.loginAction}" method="post">
        <input type="hidden" id="clientDataJSON" name="clientDataJSON"/>
        <input type="hidden" id="attestationObject" name="attestationObject"/>
        <input type="hidden" id="publicKeyCredentialId" name="publicKeyCredentialId"/>
        <input type="hidden" id="authenticatorLabel" name="authenticatorLabel"/>
        <input type="hidden" id="transports" name="transports"/>
        <input type="hidden" id="error" name="error"/>
      </form>

      <button type="button" id="registerWebAuthn" class="kc-btn kc-btn-primary">${msg("westyxCreatePasskey")}</button>

      <#if !isSetRetry?has_content && isAppInitiatedAction?has_content>
        <form action="${url.loginAction}" id="kc-webauthn-settings-form" method="post" class="kc-options kc-options-center">
          <button type="submit" id="cancelWebAuthnAIA" name="cancel-aia" value="true" class="kc-link">${msg("westyxNotNow")}</button>
        </form>
      </#if>
    </div>

    <script type="module">
      <#outputformat "JavaScript">
      import { registerByWebAuthn } from "${url.resourcesPath}/js/webauthnRegister.js";
      const registerButton = document.getElementById("registerWebAuthn");
      if (registerButton) {
        registerButton.addEventListener("click", function () {
          const input = {
            challenge: ${challenge?c},
            userid: ${userid?c},
            username: ${username?c},
            signatureAlgorithms: [<#list signatureAlgorithms as sigAlg>${sigAlg?c},</#list>],
            rpEntityName: ${rpEntityName?c},
            rpId: ${rpId?c},
            attestationConveyancePreference: ${attestationConveyancePreference?c},
            authenticatorAttachment: ${authenticatorAttachment?c},
            requireResidentKey: ${requireResidentKey?c},
            userVerificationRequirement: ${userVerificationRequirement?c},
            createTimeout: ${createTimeout?c},
            excludeCredentialIds: ${excludeCredentialIds?c},
            initLabel: ${msg("webauthn-registration-init-label")?c},
            initLabelPrompt: ${msg("webauthn-registration-init-label-prompt")?c},
            errmsg: ${msg("webauthn-unsupported-browser-text")?c}
          };
          registerByWebAuthn(input);
        }, { once: true });
      }
      </#outputformat>
    </script>
  </#if>
</@layout.registrationLayout>
