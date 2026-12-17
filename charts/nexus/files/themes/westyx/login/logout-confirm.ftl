<#import "template.ftl" as layout>
<@layout.registrationLayout; section>
  <#if section = "header">
    ${msg("westyxSignOutTitle")}
  <#elseif section = "subtitle">
    ${msg("westyxSignOutSubtitle")}
  <#elseif section = "form">
    <form class="kc-form" action="${url.logoutConfirmAction}" method="POST" data-disable-on-submit="true">
      <input type="hidden" name="session_code" value="${logoutConfirm.code}">
      <button type="submit" name="confirmLogout" id="kc-logout" class="kc-btn kc-btn-primary" tabindex="1">${msg("westyxSignOut")}</button>

      <#if !logoutConfirm.skipLink && (client.baseUrl)?has_content>
        <div class="kc-options kc-options-center">
          <a href="${client.baseUrl}" class="kc-link">${msg("doCancel")}</a>
        </div>
      </#if>
    </form>
  </#if>
</@layout.registrationLayout>
