<#import "template.ftl" as layout>
<@layout.registrationLayout; section>
  <#if section = "header">
    ${msg("westyxLinkAccountTitle", idpDisplayName)}
  <#elseif section = "subtitle">
    <#if brokerContext?? && (brokerContext.username)?has_content>
      ${msg("westyxLinkAccountSubtitle", idpDisplayName, brokerContext.username)}
    <#else>
      ${msg("westyxLinkAccountSubtitleNoUser", idpDisplayName)}
    </#if>
  <#elseif section = "form">
    <form id="kc-register-form" class="kc-form" action="${url.loginAction}" method="post" data-disable-on-submit="true">
      <button type="submit" name="submitAction" id="linkAccount" value="linkAccount" class="kc-btn kc-btn-primary">${msg("westyxLinkAccount")}</button>

      <#if !hideReviewButton?has_content>
        <button type="submit" name="submitAction" id="updateProfile" value="updateProfile" class="kc-btn kc-btn-ghost">${msg("confirmLinkIdpReviewProfile")}</button>
      </#if>

      <#if url.loginRestartFlowUrl?has_content || url.loginUrl?has_content>
        <div class="kc-options kc-options-center">
          <a href="${url.loginRestartFlowUrl!url.loginUrl}" class="kc-link">${msg("doCancel")}</a>
        </div>
      </#if>
    </form>
  </#if>
</@layout.registrationLayout>
