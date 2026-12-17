<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false; section>
  <#if section = "header">
    ${msg("westyxErrorTitle")}
  <#elseif section = "subtitle">
    ${msg("westyxErrorSubtitle")}
  <#elseif section = "form">
    <div class="kc-form">
      <div class="kc-banner is-danger" role="alert">
        <p class="kc-banner-title">${msg("westyxErrorBannerTitle")}</p>
        <p class="kc-banner-desc">
          ${kcSanitize(message.summary)?no_esc}<#if traceId??> (${msg("traceIdSupportMessage", traceId)})</#if>
        </p>
      </div>

      <#if !skipLink?? && client?? && client.baseUrl?has_content>
        <a id="backToApplication" href="${client.baseUrl}" class="kc-btn kc-btn-primary">${msg("westyxBackToSignIn")}</a>
      </#if>
    </div>
  </#if>
</@layout.registrationLayout>
