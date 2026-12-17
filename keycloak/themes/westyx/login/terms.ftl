<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false; section>
  <#if section = "header">
    ${msg("westyxTermsTitle")}
  <#elseif section = "subtitle">
    ${msg("westyxTermsSubtitle")}
  <#elseif section = "form">
    <#assign termsBody = msg("termsText")!''>
    <#if termsBody?trim?has_content && termsBody != "termsText">
      <div class="kc-terms-box" id="kc-terms-text">${kcSanitize(termsBody)?no_esc}</div>
    </#if>

    <form class="kc-form" action="${url.loginAction}" method="POST" data-disable-on-submit="true">
      <button type="submit" name="accept" id="kc-accept" class="kc-btn kc-btn-primary">${msg("westyxAcceptTerms")}</button>
      <div class="kc-options kc-options-center">
        <button type="submit" name="cancel" id="kc-decline" class="kc-link">${msg("doDecline")}</button>
      </div>
    </form>
  </#if>
</@layout.registrationLayout>
