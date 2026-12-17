<#macro registrationLayout bodyClass="" displayInfo=false displayMessage=true displayRequiredFields=false>
<!DOCTYPE html>
<html lang="<#if locale??>${locale.currentLanguageTag}<#else>en</#if>">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="robots" content="noindex, nofollow">
  <title>${msg("loginTitle", (realm.displayName)!"Westyx Nexus")}</title>
  <script src="${url.resourcesPath}/js/theme-init.js"></script>
  <link rel="stylesheet" href="${url.resourcesPath}/css/westyx-kc.css">
  <script src="${url.resourcesPath}/js/westyx-kc.js" defer></script>
  <#if scripts??>
    <#list scripts as script>
      <script src="${script}" type="text/javascript"></script>
    </#list>
  </#if>
</head>
<body class="${bodyClass}">
<div class="kc-shell">
  <main class="kc-form-panel">
    <div class="kc-form-half">
      <header class="kc-brand">
        <img class="kc-brand-logo" src="${url.resourcesPath}/img/nexus-logo.webp" alt="" width="64" height="64">
        <span class="kc-brand-name">${msg("westyxBrandName")}</span>
      </header>

      <div class="kc-form-body">
        <div class="kc-card">
          <#assign headerContent><#nested "header"></#assign>
          <#assign subtitleContent><#nested "subtitle"></#assign>
          <#if headerContent?markup_string?trim?has_content || subtitleContent?markup_string?trim?has_content>
            <div class="kc-head">
              <#if headerContent?markup_string?trim?has_content>
                <h1 class="kc-title">${headerContent}</h1>
              </#if>
              <#if subtitleContent?markup_string?trim?has_content>
                <p class="kc-subtitle">${subtitleContent}</p>
              </#if>
            </div>
          </#if>

          <#if displayMessage && message?has_content && (message.type != 'warning' || !isAppInitiatedAction??)>
            <@alert/>
          </#if>

          <#nested "form">
          <#nested "socialProviders">

          <#if displayInfo>
            <#nested "info">
          </#if>
        </div>
      </div>

      <#assign footnoteContent><#nested "footnote"></#assign>
      <#if footnoteContent?markup_string?trim?has_content>
        <p class="kc-footnote">${footnoteContent}</p>
      </#if>
    </div>
  </main>

  <aside class="kc-brand-panel" aria-label="${msg('westyxBrandName')}">
    <div class="kc-brand-half">
      <div class="kc-pitch">
        <p class="kc-eyebrow">${msg("westyxEyebrow")}</p>
        <h2 class="kc-headline">${msg("westyxHeadline")}</h2>
        <ul class="kc-points">
          <li class="kc-point"><@checkIcon/><span>${msg("westyxPoint1")}</span></li>
          <li class="kc-point"><@checkIcon/><span>${msg("westyxPoint2")}</span></li>
          <li class="kc-point"><@checkIcon/><span>${msg("westyxPoint3")}</span></li>
        </ul>
      </div>

      <p class="kc-brand-footer">${msg("westyxFooter")}</p>
    </div>
  </aside>
</div>
</body>
</html>
</#macro>

<#macro alert>
<#if message?has_content>
  <#assign tone = (message.type == "error")?then("danger", message.type)>
  <div class="kc-banner is-${tone}" role="alert">
    <p class="kc-banner-desc">${kcSanitize(message.summary)?no_esc}</p>
  </div>
</#if>
</#macro>

<#macro checkIcon class="kc-point-ico">
<svg class="${class}" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
  <path d="M3 8.5l3.2 3.2L13 5"/>
</svg>
</#macro>

<#macro keyIcon>
<svg class="kc-btn-ico kc-btn-ico-tint" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
  <path d="m15.5 7.5 2.3 2.3a1 1 0 0 0 1.4 0l2.1-2.1a1 1 0 0 0 0-1.4L19 4"/>
  <path d="m21 2-9.6 9.6"/>
  <circle cx="7.5" cy="15.5" r="5.5"/>
</svg>
</#macro>

<#macro eye>
<button type="button" class="kc-eye" aria-label="${msg('showPassword')}" aria-pressed="false">
  <svg class="kc-eye-on" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
    <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/>
    <circle cx="12" cy="12" r="3"/>
  </svg>
  <svg class="kc-eye-off" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
    <path d="M9.88 9.88a3 3 0 1 0 4.24 4.24"/>
    <path d="M10.73 5.08A10.43 10.43 0 0 1 12 5c6.5 0 10 7 10 7a13.16 13.16 0 0 1-1.67 2.68"/>
    <path d="M6.61 6.61A13.526 13.526 0 0 0 2 12s3.5 7 10 7a9.74 9.74 0 0 0 5.39-1.61"/>
    <line x1="2" y1="2" x2="22" y2="22"/>
  </svg>
</button>
</#macro>

<#macro toggle id name label checked=false tabindex="">
<label class="kc-toggle" for="${id}">
  <input class="kc-toggle-input" type="checkbox" id="${id}" name="${name}" value="on"<#if checked> checked</#if><#if tabindex?has_content> tabindex="${tabindex}"</#if>>
  <span class="kc-toggle-track" aria-hidden="true"><span class="kc-toggle-thumb"></span></span>
  <span>${label}</span>
</label>
</#macro>

<#macro passwordStrength id="kc-pw-strength">
<div class="kc-pw-strength" id="${id}" data-strength="none" aria-live="polite">
  <div class="kc-pw-bars">
    <div class="kc-pw-seg"></div>
    <div class="kc-pw-seg"></div>
    <div class="kc-pw-seg"></div>
  </div>
  <span class="kc-pw-label"></span>
</div>
</#macro>

<#macro providerIcon alias>
<#assign key = (alias!'')?lower_case>
<#if key?contains("github")>
  <svg class="kc-btn-ico kc-btn-ico-brand" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
    <path d="M12 .297c-6.63 0-12 5.373-12 12 0 5.303 3.438 9.8 8.205 11.385.6.113.82-.258.82-.577 0-.285-.01-1.04-.015-2.04-3.338.724-4.042-1.61-4.042-1.61C7.668 17.51 6.879 17.14 6.879 17.14c-1.087-.744.084-.729.084-.729 1.205.084 1.838 1.236 1.838 1.236 1.07 1.835 2.809 1.305 3.495.998.108-.776.417-1.305.76-1.605-2.665-.3-5.466-1.332-5.466-5.93 0-1.31.465-2.38 1.235-3.22-.135-.303-.54-1.523.105-3.176 0 0 1.005-.322 3.3 1.23.96-.267 1.98-.399 3-.405 1.02.006 2.04.138 3 .405 2.28-1.552 3.285-1.23 3.285-1.23.645 1.653.24 2.873.12 3.176.765.84 1.23 1.91 1.23 3.22 0 4.61-2.805 5.625-5.475 5.92.42.36.81 1.096.81 2.22 0 1.606-.015 2.896-.015 3.286 0 .315.21.69.825.57C20.565 22.092 24 17.592 24 12.297c0-6.627-5.373-12-12-12"/>
  </svg>
<#elseif key?contains("gitlab")>
  <svg class="kc-btn-ico" viewBox="0 0 24 24" aria-hidden="true">
    <path fill="#fc6d26" d="M23.546 10.93L13.067.452c-.604-.603-1.582-.603-2.188 0L.452 10.879c-.603.605-.603 1.584 0 2.189l10.48 10.478c.604.604 1.582.604 2.186 0l10.428-10.428c.604-.605.604-1.583 0-2.188zm-1.923-1.011l-4.29 1.608-1.97-6.064c-.114-.35-.61-.35-.724 0l-1.97 6.064H9.33l-1.97-6.064c-.114-.35-.61-.35-.724 0L4.667 11.527.377 9.919" opacity="0"/>
    <path fill="#fc6d26" d="M22.65 14.39L12 22.13 1.35 14.39a.84.84 0 0 1-.3-.94l1.22-3.78 2.44-7.51A.42.42 0 0 1 5.1 2a.43.43 0 0 1 .4.29l2.44 7.49h8.12l2.44-7.49a.43.43 0 0 1 .4-.29.42.42 0 0 1 .39.29l2.44 7.51 1.22 3.78a.84.84 0 0 1-.3.94z"/>
  </svg>
<#elseif key?contains("google")>
  <svg class="kc-btn-ico" viewBox="0 0 24 24" aria-hidden="true">
    <path d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z" fill="#4285F4"/>
    <path d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z" fill="#34A853"/>
    <path d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l3.66-2.84z" fill="#FBBC05"/>
    <path d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z" fill="#EA4335"/>
  </svg>
<#elseif key?contains("microsoft") || key?contains("entra") || key?contains("azure")>
  <svg class="kc-btn-ico" viewBox="0 0 21 21" aria-hidden="true">
    <rect x="1" y="1" width="9" height="9" fill="#f25022"/>
    <rect x="11" y="1" width="9" height="9" fill="#7fba00"/>
    <rect x="1" y="11" width="9" height="9" fill="#00a4ef"/>
    <rect x="11" y="11" width="9" height="9" fill="#ffb900"/>
  </svg>
<#else>
  <svg class="kc-btn-ico kc-btn-ico-tint" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
    <circle cx="12" cy="12" r="10"/>
    <path d="M2 12h20"/>
    <path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/>
  </svg>
</#if>
</#macro>
