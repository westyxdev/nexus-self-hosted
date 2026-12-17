<#import "template.ftl" as layout>
<#macro renderProfileAttr attribute autofocusFlag=false>
  <#assign attrErr = messagesPerField.existsError('${attribute.name}')>
  <#assign inputType = attribute.annotations.inputType!''>
  <#assign htmlType = inputType?starts_with("html5-")?then(inputType[6..], (inputType?has_content)?then(inputType, (attribute.name == "email")?then("email", "text")))>
  <div class="kc-field">
    <label class="kc-label" for="${attribute.name}">
      ${advancedMsg(attribute.displayName!attribute.name)}<#if attribute.required><span class="kc-label-req" aria-hidden="true">*</span></#if>
    </label>
    <#if attribute.annotations.inputHelperTextBefore??>
      <span class="kc-field-hint">${kcSanitize(advancedMsg(attribute.annotations.inputHelperTextBefore))?no_esc}</span>
    </#if>
    <#if inputType == 'textarea'>
      <textarea id="${attribute.name}" name="${attribute.name}" class="kc-input<#if attrErr> is-error</#if>"
                aria-invalid="<#if attrErr>true</#if>"<#if attribute.readOnly> disabled</#if>>${(attribute.value!'')}</textarea>
    <#elseif inputType == 'select' || inputType == 'multiselect'>
      <#assign options = (attribute.annotations.inputOptionsFromValidation?? && attribute.validators[attribute.annotations.inputOptionsFromValidation]?? && attribute.validators[attribute.annotations.inputOptionsFromValidation].options??)?then(attribute.validators[attribute.annotations.inputOptionsFromValidation].options, (attribute.validators.options?? && attribute.validators.options.options??)?then(attribute.validators.options.options, []))>
      <select id="${attribute.name}" name="${attribute.name}" class="kc-input<#if attrErr> is-error</#if>"
              aria-invalid="<#if attrErr>true</#if>"<#if attribute.readOnly> disabled</#if><#if inputType == 'multiselect'> multiple</#if>>
        <#if inputType == 'select'><option value=""></option></#if>
        <#list options as option>
          <option value="${option}"<#if attribute.values?seq_contains(option)> selected</#if>><#if attribute.annotations.inputOptionLabels??>${advancedMsg(attribute.annotations.inputOptionLabels[option]!option)}<#elseif attribute.annotations.inputOptionLabelsI18nPrefix??>${msg(attribute.annotations.inputOptionLabelsI18nPrefix + '.' + option)}<#else>${option}</#if></option>
        </#list>
      </select>
    <#else>
      <input type="${htmlType}" id="${attribute.name}" name="${attribute.name}" value="${(attribute.value!'')}"
             class="kc-input<#if attrErr> is-error</#if>"
             aria-invalid="<#if attrErr>true</#if>"
             <#if attribute.readOnly> disabled</#if>
             <#if attribute.autocomplete??> autocomplete="${attribute.autocomplete}"</#if>
             <#if attribute.annotations.inputTypePlaceholder??> placeholder="${advancedMsg(attribute.annotations.inputTypePlaceholder)}"</#if>
             <#if attribute.annotations.inputTypePattern??> pattern="${attribute.annotations.inputTypePattern}"</#if>
             <#if attribute.annotations.inputTypeMaxlength??> maxlength="${attribute.annotations.inputTypeMaxlength}"</#if>
             <#if attribute.annotations.inputTypeMinlength??> minlength="${attribute.annotations.inputTypeMinlength}"</#if>
             <#if autofocusFlag> autofocus</#if>
             <#list attribute.html5DataAnnotations as key, value> data-${key}="${value}"</#list>/>
    </#if>
    <#if attrErr>
      <span id="input-error-${attribute.name}" class="kc-field-err" aria-live="polite">${kcSanitize(messagesPerField.get('${attribute.name}'))?no_esc}</span>
    </#if>
    <#if attribute.annotations.inputHelperTextAfter??>
      <span class="kc-field-hint">${kcSanitize(advancedMsg(attribute.annotations.inputHelperTextAfter))?no_esc}</span>
    </#if>
  </div>
</#macro>

<@layout.registrationLayout displayMessage=messagesPerField.exists('global') displayRequiredFields=true; section>
  <#if section = "header">
    ${msg("westyxUpdateProfileTitle")}
  <#elseif section = "subtitle">
    ${msg("westyxUpdateProfileSubtitle")}
  <#elseif section = "form">
    <form id="kc-update-profile-form" class="kc-form" action="${url.loginAction}" method="post" data-disable-on-submit="true">
      <#if profile?? && profile.attributes?has_content>
        <#assign firstAttr = "">
        <#assign lastAttr = "">
        <#list profile.attributes as a>
          <#if a.name == "firstName"><#assign firstAttr = a></#if>
          <#if a.name == "lastName"><#assign lastAttr = a></#if>
        </#list>

        <#assign renderedNamePair = false>
        <#list profile.attributes as attribute>
          <#if attribute.name == 'locale' && realm.internationalizationEnabled && locale.currentLanguageTag?has_content>
            <input type="hidden" id="${attribute.name}" name="${attribute.name}" value="${locale.currentLanguageTag}"/>
          <#elseif (attribute.name == "firstName" || attribute.name == "lastName") && firstAttr?is_hash && lastAttr?is_hash>
            <#if !renderedNamePair>
              <#assign renderedNamePair = true>
              <div class="kc-2col">
                <@renderProfileAttr attribute=firstAttr autofocusFlag=true/>
                <@renderProfileAttr attribute=lastAttr autofocusFlag=false/>
              </div>
            </#if>
          <#else>
            <@renderProfileAttr attribute=attribute autofocusFlag=(attribute?index == 0)/>
          </#if>
        </#list>

        <#list profile.html5DataAnnotations?keys as key>
          <script type="module" src="${url.resourcesPath}/js/${key}.js"></script>
        </#list>
      </#if>

      <button type="submit" class="kc-btn kc-btn-primary">${msg("westyxSaveAndContinue")}</button>
      <#if isAppInitiatedAction??>
        <div class="kc-options kc-options-center">
          <button type="submit" name="cancel-aia" value="true" class="kc-link" formnovalidate>${msg("doCancel")}</button>
        </div>
      </#if>
    </form>
  </#if>
</@layout.registrationLayout>
