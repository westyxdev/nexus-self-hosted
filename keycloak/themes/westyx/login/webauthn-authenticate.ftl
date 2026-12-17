<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=false; section>
  <#if section = "header">
    ${msg("westyxPasskeyTitle")}
  <#elseif section = "subtitle">
    ${msg("westyxPasskeySubtitle")}
  <#elseif section = "form">
    <div class="kc-form">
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

        <#if shouldDisplayAuthenticators?? && shouldDisplayAuthenticators && authenticators.authenticators?has_content>
          <div class="kc-option-list">
            <#list authenticators.authenticators as authenticator>
              <div class="kc-option-card" id="kc-webauthn-authenticator-item-${authenticator?index}">
                <span class="kc-option-text">
                  <span class="kc-option-title" id="kc-webauthn-authenticator-label-${authenticator?index}">${authenticator.label}</span>
                  <#if authenticator.createdAt?has_content>
                    <span class="kc-option-meta">${msg('webauthn-createdAt-label')} ${authenticator.createdAt}</span>
                  </#if>
                </span>
              </div>
            </#list>
          </div>
        </#if>
      </#if>

      <button type="button" id="authenticateWebAuthnButton" class="kc-btn kc-btn-primary" autofocus>${msg("westyxUsePasskey")}</button>

      <#if url.loginRestartFlowUrl?has_content || url.loginUrl?has_content>
        <div class="kc-options kc-options-center">
          <a href="${url.loginRestartFlowUrl!url.loginUrl}" class="kc-link">${msg("westyxTryAnotherWay")}</a>
        </div>
      </#if>
    </div>

    <script type="module">
      <#outputformat "JavaScript">
      import { authenticateByWebAuthn } from "${url.resourcesPath}/js/webauthnAuthenticate.js";
      const authButton = document.getElementById("authenticateWebAuthnButton");
      if (authButton) {
        authButton.addEventListener("click", function () {
          const input = {
            isUserIdentified: ${isUserIdentified},
            challenge: ${challenge?c},
            userVerification: ${userVerification?c},
            rpId: ${rpId?c},
            createTimeout: ${createTimeout?c},
            errmsg: ${msg("webauthn-unsupported-browser-text")?c}
          };
          authenticateByWebAuthn(input);
        }, { once: true });
      }
      </#outputformat>
    </script>
  </#if>
</@layout.registrationLayout>
