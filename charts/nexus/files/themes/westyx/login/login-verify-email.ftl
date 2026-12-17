<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=false; section>
  <#if section = "header">
    ${msg("westyxVerifyEmailTitle")}
  <#elseif section = "subtitle">
    <#if verifyEmail??>
      ${msg("westyxVerifyEmailSubtitle", verifyEmail)}
    <#elseif user?? && (user.email)?has_content>
      ${msg("westyxVerifyEmailSubtitle", user.email)}
    <#else>
      ${msg("emailVerifyInstruction2")}
    </#if>
  <#elseif section = "form">
    <#if isAppInitiatedAction??>
      <form id="kc-verify-email-form" class="kc-form" action="${url.loginAction}" method="post" data-disable-on-submit="true">
        <button type="submit" class="kc-btn kc-btn-primary">${msg("westyxResendEmail")}</button>
        <div class="kc-options kc-options-center">
          <button type="submit" name="cancel-aia" value="true" class="kc-link" formnovalidate>${msg("doCancel")}</button>
        </div>
      </form>
    <#else>
      <div class="kc-form">
        <a href="${url.loginAction}" class="kc-btn kc-btn-primary">${msg("westyxResendEmail")}</a>
        <div class="kc-options kc-options-center">
          <a href="${url.loginRestartFlowUrl!url.loginUrl}" class="kc-link">${msg("westyxBackToSignIn")}</a>
        </div>
      </div>
    </#if>
  </#if>
</@layout.registrationLayout>
