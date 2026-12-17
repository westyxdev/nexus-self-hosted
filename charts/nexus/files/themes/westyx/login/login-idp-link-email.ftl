<#import "template.ftl" as layout>
<@layout.registrationLayout; section>
  <#if section = "header">
    ${msg("westyxLinkByEmailTitle")}
  <#elseif section = "subtitle">
    <#if brokerContext?? && (brokerContext.username)?has_content>
      ${msg("westyxLinkByEmailSubtitle", brokerContext.username, idpDisplayName)}
    <#else>
      ${msg("emailLinkIdpTitle", idpDisplayName)}
    </#if>
  <#elseif section = "form">
    <div class="kc-form">
      <a href="${url.loginAction}" class="kc-btn kc-btn-primary">${msg("westyxResendEmail")}</a>
      <#if url.loginRestartFlowUrl?has_content || url.loginUrl?has_content>
        <div class="kc-options kc-options-center">
          <a href="${url.loginRestartFlowUrl!url.loginUrl}" class="kc-link">${msg("westyxBackToSignIn")}</a>
        </div>
      </#if>
    </div>
  </#if>
</@layout.registrationLayout>
