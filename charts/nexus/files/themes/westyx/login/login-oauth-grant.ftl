<#import "template.ftl" as layout>
<@layout.registrationLayout bodyClass="oauth"; section>
  <#assign clientName = (client.name?has_content)?then(advancedMsg(client.name), client.clientId)/>
  <#if section = "header">
    ${msg("westyxOAuthTitle", clientName)}
  <#elseif section = "subtitle">
    ${msg("westyxOAuthSubtitle", clientName)}
  <#elseif section = "form">
    <div class="kc-form">
      <#if oauth.clientScopesRequested?? && oauth.clientScopesRequested?has_content>
        <ul class="kc-scopes">
          <#list oauth.clientScopesRequested as clientScope>
            <li class="kc-scope-item">
              <@layout.checkIcon/>
              <span>
                <#if !clientScope.dynamicScopeParameter??>
                  ${advancedMsg(clientScope.consentScreenText)}
                <#else>
                  ${advancedMsg(clientScope.consentScreenText)}: <strong>${clientScope.dynamicScopeParameter}</strong>
                </#if>
              </span>
            </li>
          </#list>
        </ul>
      </#if>

      <#if client.attributes.policyUri?? || client.attributes.tosUri??>
        <p class="kc-subtitle">
          <#if client.attributes.tosUri??>
            <a href="${client.attributes.tosUri}" target="_blank" rel="noopener" class="kc-link">${msg("oauthGrantTos")}</a>
          </#if>
          <#if client.attributes.policyUri??>
            <#if client.attributes.tosUri??> &middot; </#if>
            <a href="${client.attributes.policyUri}" target="_blank" rel="noopener" class="kc-link">${msg("oauthGrantPolicy")}</a>
          </#if>
        </p>
      </#if>

      <form class="kc-form" action="${url.oauthAction}" method="POST" data-disable-on-submit="true">
        <input type="hidden" name="code" value="${oauth.code}">
        <button type="submit" name="accept" id="kc-login" class="kc-btn kc-btn-primary">${msg("westyxAllow")}</button>
        <div class="kc-options kc-options-center">
          <button type="submit" name="cancel" id="kc-cancel" class="kc-link">${msg("westyxDeny")}</button>
        </div>
      </form>
    </div>
  </#if>
</@layout.registrationLayout>
