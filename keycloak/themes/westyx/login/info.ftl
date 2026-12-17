<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false; section>
  <#if section = "header">
    <#if messageHeader??>
      ${kcSanitize(msg("${messageHeader}"))?no_esc}
    <#else>
      ${msg("westyxInfoTitle")}
    </#if>
  <#elseif section = "subtitle">
    <#if message?has_content>
      ${kcSanitize(message.summary)?no_esc}
    </#if>
  <#elseif section = "form">
    <div class="kc-form">
      <#if requiredActions??>
        <ul class="kc-scopes">
          <#list requiredActions as reqActionItem>
            <li class="kc-scope-item">
              <@layout.checkIcon/>
              <span>${kcSanitize(msg("requiredAction.${reqActionItem}"))?no_esc}</span>
            </li>
          </#list>
        </ul>
      </#if>

      <#if !skipLink??>
        <#if pageRedirectUri?has_content>
          <a href="${pageRedirectUri}" class="kc-btn kc-btn-primary">${msg("westyxContinueToConsole")}</a>
        <#elseif actionUri?has_content>
          <a href="${actionUri}" class="kc-btn kc-btn-primary">${kcSanitize(msg("proceedWithAction"))?no_esc}</a>
        <#elseif client?? && client.baseUrl?has_content>
          <a href="${client.baseUrl}" class="kc-btn kc-btn-primary">${kcSanitize(msg("backToApplication"))?no_esc}</a>
        </#if>
      </#if>
    </div>
  </#if>
</@layout.registrationLayout>
