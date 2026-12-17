<#import "template.ftl" as layout>
<@layout.registrationLayout; section>
  <#if section = "header">
    ${msg("westyxPageExpiredTitle")}
  <#elseif section = "subtitle">
    ${msg("westyxPageExpiredSubtitle")}
  <#elseif section = "form">
    <div class="kc-form">
      <a id="loginRestartLink" href="${url.loginRestartFlowUrl}" class="kc-btn kc-btn-primary">${msg("westyxRestartSignIn")}</a>
      <div class="kc-options kc-options-center">
        <a id="loginContinueLink" href="${url.loginAction}" class="kc-link">${msg("westyxContinueWhereLeftOff")}</a>
      </div>
    </div>
  </#if>
</@layout.registrationLayout>
