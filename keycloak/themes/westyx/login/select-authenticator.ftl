<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=false; section>
  <#if section = "header">
    ${msg("westyxSelectMethodTitle")}
  <#elseif section = "subtitle">
    <#if auth?? && (auth.attemptedUsername)?has_content>
      ${msg("westyxSelectMethodSubtitle", auth.attemptedUsername)}
    <#else>
      ${msg("westyxSelectMethodSubtitleAnon")}
    </#if>
  <#elseif section = "form">
    <form id="kc-select-credential-form" class="kc-form" action="${url.loginAction}" method="post" data-disable-on-submit="true">
      <div class="kc-option-list">
        <#list auth.authenticationSelections as selection>
          <button type="submit" class="kc-option-card" name="authenticationExecution" value="${selection.authExecId}">
            <span class="kc-option-radio" aria-hidden="true"><span class="kc-option-radio-dot"></span></span>
            <span class="kc-option-text">
              <span class="kc-option-title">${msg('${selection.displayName}')}</span>
              <#if selection.helpText?has_content>
                <span class="kc-option-meta">${msg('${selection.helpText}')}</span>
              </#if>
            </span>
          </button>
        </#list>
      </div>

      <#if url.loginRestartFlowUrl?has_content || url.loginUrl?has_content>
        <div class="kc-options kc-options-center">
          <a href="${url.loginRestartFlowUrl!url.loginUrl}" class="kc-link">${msg("westyxBackToSignIn")}</a>
        </div>
      </#if>
    </form>
  </#if>
</@layout.registrationLayout>
