<#import "template.ftl" as layout>
<#import "register-commons.ftl" as registerCommons>
<#macro renderAttr attribute autofocusFlag=false>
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
                aria-invalid="<#if attrErr>true</#if>"<#if attribute.readOnly> disabled</#if>
                <#if attribute.annotations.inputTypeMaxlength??> maxlength="${attribute.annotations.inputTypeMaxlength}"</#if>>${(attribute.value!'')}</textarea>
    <#elseif inputType == 'select' || inputType == 'multiselect'>
      <#assign options = (attribute.annotations.inputOptionsFromValidation?? && attribute.validators[attribute.annotations.inputOptionsFromValidation]?? && attribute.validators[attribute.annotations.inputOptionsFromValidation].options??)?then(attribute.validators[attribute.annotations.inputOptionsFromValidation].options, (attribute.validators.options?? && attribute.validators.options.options??)?then(attribute.validators.options.options, []))>
      <select id="${attribute.name}" name="${attribute.name}" class="kc-input<#if attrErr> is-error</#if>"
              aria-invalid="<#if attrErr>true</#if>"<#if attribute.readOnly> disabled</#if><#if inputType == 'multiselect'> multiple</#if>>
        <#if inputType == 'select'><option value=""></option></#if>
        <#list options as option>
          <option value="${option}"<#if attribute.values?seq_contains(option)> selected</#if>><#if attribute.annotations.inputOptionLabels??>${advancedMsg(attribute.annotations.inputOptionLabels[option]!option)}<#elseif attribute.annotations.inputOptionLabelsI18nPrefix??>${msg(attribute.annotations.inputOptionLabelsI18nPrefix + '.' + option)}<#else>${option}</#if></option>
        </#list>
      </select>
    <#elseif inputType == 'select-radiobuttons' || inputType == 'multiselect-checkboxes'>
      <#assign ctlType = (inputType == 'select-radiobuttons')?then('radio', 'checkbox')>
      <#assign options = (attribute.annotations.inputOptionsFromValidation?? && attribute.validators[attribute.annotations.inputOptionsFromValidation]?? && attribute.validators[attribute.annotations.inputOptionsFromValidation].options??)?then(attribute.validators[attribute.annotations.inputOptionsFromValidation].options, (attribute.validators.options?? && attribute.validators.options.options??)?then(attribute.validators.options.options, []))>
      <div class="kc-check-group">
        <#list options as option>
          <label class="<#if ctlType == 'radio'>kc-radio-inline<#else>kc-checkbox-inline</#if>" for="${attribute.name}-${option}">
            <input type="${ctlType}" id="${attribute.name}-${option}" name="${attribute.name}" value="${option}"<#if attribute.readOnly> disabled</#if><#if attribute.values?seq_contains(option)> checked</#if>>
            <span><#if attribute.annotations.inputOptionLabels??>${advancedMsg(attribute.annotations.inputOptionLabels[option]!option)}<#elseif attribute.annotations.inputOptionLabelsI18nPrefix??>${msg(attribute.annotations.inputOptionLabelsI18nPrefix + '.' + option)}<#else>${option}</#if></span>
          </label>
        </#list>
      </div>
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
    <#if messageHeader??>
      ${kcSanitize(msg("${messageHeader}"))?no_esc}
    <#else>
      ${msg("westyxRegisterTitle")}
    </#if>
  <#elseif section = "subtitle">
    ${msg("westyxRegisterSubtitle")}
  <#elseif section = "form">
    <form id="kc-register-form" class="kc-form" action="${url.registrationAction}" method="post" data-disable-on-submit="true">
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
                <@renderAttr attribute=firstAttr autofocusFlag=true/>
                <@renderAttr attribute=lastAttr autofocusFlag=false/>
              </div>
            </#if>
          <#else>
            <@renderAttr attribute=attribute autofocusFlag=(attribute?index == 0)/>
          </#if>

          <#if passwordRequired?? && (attribute.name == 'username' || (attribute.name == 'email' && realm.registrationEmailAsUsername))>
            <div class="kc-field-group">
              <div class="kc-field">
                <label class="kc-label" for="password">${msg("password")}<span class="kc-label-req" aria-hidden="true">*</span></label>
                <div class="kc-input-wrap">
                  <input class="kc-input has-toggle<#if messagesPerField.existsError('password','password-confirm')> is-error</#if>"
                         type="password" id="password" name="password"
                         autocomplete="new-password" data-password-strength="kc-pw-strength"
                         aria-invalid="<#if messagesPerField.existsError('password','password-confirm')>true</#if>" dir="ltr"/>
                  <@layout.eye/>
                </div>
                <#if messagesPerField.existsError('password')>
                  <span id="input-error-password" class="kc-field-err" aria-live="polite">${kcSanitize(messagesPerField.get('password'))?no_esc}</span>
                </#if>
              </div>
              <@layout.passwordStrength id="kc-pw-strength"/>
            </div>

            <div class="kc-field">
              <label class="kc-label" for="password-confirm">${msg("passwordConfirm")}<span class="kc-label-req" aria-hidden="true">*</span></label>
              <div class="kc-input-wrap">
                <input class="kc-input has-toggle<#if messagesPerField.existsError('password-confirm')> is-error</#if>"
                       type="password" id="password-confirm" name="password-confirm"
                       autocomplete="new-password"
                       aria-invalid="<#if messagesPerField.existsError('password-confirm')>true</#if>" dir="ltr"/>
                <@layout.eye/>
              </div>
              <#if messagesPerField.existsError('password-confirm')>
                <span id="input-error-password-confirm" class="kc-field-err" aria-live="polite">${kcSanitize(messagesPerField.get('password-confirm'))?no_esc}</span>
              </#if>
            </div>
          </#if>
        </#list>

        <#list profile.html5DataAnnotations?keys as key>
          <script type="module" src="${url.resourcesPath}/js/${key}.js"></script>
        </#list>
      <#else>
        <div class="kc-2col">
          <div class="kc-field">
            <label class="kc-label" for="firstName">${msg("firstName")}</label>
            <input class="kc-input<#if messagesPerField.existsError('firstName')> is-error</#if>" type="text" id="firstName" name="firstName" value="${(register.formData.firstName!'')}" autocomplete="given-name" autofocus/>
          </div>
          <div class="kc-field">
            <label class="kc-label" for="lastName">${msg("lastName")}</label>
            <input class="kc-input<#if messagesPerField.existsError('lastName')> is-error</#if>" type="text" id="lastName" name="lastName" value="${(register.formData.lastName!'')}" autocomplete="family-name"/>
          </div>
        </div>
        <div class="kc-field">
          <label class="kc-label" for="email">${msg("email")}</label>
          <input class="kc-input<#if messagesPerField.existsError('email')> is-error</#if>" type="email" id="email" name="email" value="${(register.formData.email!'')}" autocomplete="email"/>
        </div>
      </#if>

      <@registerCommons.termsAcceptance/>

      <#if recaptchaRequired?? && (recaptchaVisible!false)>
        <div class="g-recaptcha" data-size="compact" data-sitekey="${recaptchaSiteKey}" data-action="${recaptchaAction!''}"></div>
      </#if>

      <#if recaptchaRequired?? && !(recaptchaVisible!false)>
        <script>
          function onSubmitRecaptcha() {
            document.getElementById("kc-register-form").requestSubmit();
          }
        </script>
        <button class="kc-btn kc-btn-primary g-recaptcha"
                data-sitekey="${recaptchaSiteKey}" data-callback="onSubmitRecaptcha"
                data-action="${recaptchaAction!''}" type="submit">${msg("doRegister")}</button>
      <#else>
        <button type="submit" class="kc-btn kc-btn-primary">${msg("doRegister")}</button>
      </#if>

      <div class="kc-options kc-options-center">
        <a href="${url.loginUrl}" class="kc-link kc-link-muted">${msg("westyxAlreadyHaveAccount")} <strong>${msg("doLogIn")}</strong></a>
      </div>
    </form>
  <#elseif section = "socialProviders">
    <#if social?? && social.providers?has_content>
      <div class="kc-alternatives">
        <div class="kc-divider"><span>${msg("westyxOrSignUpWith")}</span></div>
        <div class="kc-providers">
          <#list social.providers as p>
            <a id="social-${p.alias}" href="${p.loginUrl}" class="kc-btn kc-btn-ghost">
              <@layout.providerIcon alias=p.alias/>
              <span>${p.displayName!p.alias}</span>
            </a>
          </#list>
        </div>
      </div>
    </#if>
  <#elseif section = "footnote">
    ${msg("westyxRegisterTermsPrefix")} ${msg("westyxRegisterTermsLink")} ${msg("westyxRegisterTermsAnd")} ${msg("westyxRegisterPrivacyLink")}.
  </#if>
</@layout.registrationLayout>
