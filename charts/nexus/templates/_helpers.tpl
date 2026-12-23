{{/*
Expand the name of the chart.
*/}}
{{- define "nexus.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "nexus.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- $name := default .Chart.Name .Values.nameOverride -}}
{{- if contains $name .Release.Name -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}
{{- end -}}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "nexus.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Common labels.
*/}}
{{- define "nexus.labels" -}}
helm.sh/chart: {{ include "nexus.chart" . }}
{{ include "nexus.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}

{{/*
Selector labels.
*/}}
{{- define "nexus.selectorLabels" -}}
app.kubernetes.io/name: {{ include "nexus.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{/*
Component labels helper.
*/}}
{{- define "nexus.componentLabels" -}}
{{ include "nexus.labels" .context }}
app.kubernetes.io/component: {{ .component }}
{{- end -}}

{{/*
Component selector labels helper.
*/}}
{{- define "nexus.componentSelectorLabels" -}}
{{ include "nexus.selectorLabels" .context }}
app.kubernetes.io/component: {{ .component }}
{{- end -}}

{{/*
Core Secret name (either existingSecret or chart-managed).
*/}}
{{- define "nexus.secretName" -}}
{{- if .Values.nexus.secrets.existingSecret -}}
{{- .Values.nexus.secrets.existingSecret -}}
{{- else -}}
{{- printf "%s-secrets" (include "nexus.fullname" .) -}}
{{- end -}}
{{- end -}}

{{/*
Database Secret name.
*/}}
{{- define "nexus.databaseSecretName" -}}
{{- if and (not .Values.postgresql.enabled) .Values.externalDatabase.existingSecret -}}
{{- .Values.externalDatabase.existingSecret -}}
{{- else -}}
{{- include "nexus.secretName" . -}}
{{- end -}}
{{- end -}}

{{/*
Redis/Valkey Secret name.
*/}}
{{- define "nexus.redisSecretName" -}}
{{- if and (not .Values.valkey.enabled) .Values.externalRedis.existingSecret -}}
{{- .Values.externalRedis.existingSecret -}}
{{- else -}}
{{- include "nexus.secretName" . -}}
{{- end -}}
{{- end -}}

{{/*
Keycloak Admin Client Secret name.
*/}}
{{- define "nexus.keycloakSecretName" -}}
{{- if and (not .Values.keycloak.enabled) .Values.externalKeycloak.existingSecret -}}
{{- .Values.externalKeycloak.existingSecret -}}
{{- else -}}
{{- include "nexus.secretName" . -}}
{{- end -}}
{{- end -}}

{{/*
License Secret name.
*/}}
{{- define "nexus.licenseSecretName" -}}
{{- if .Values.nexus.license.existingSecret -}}
{{- .Values.nexus.license.existingSecret -}}
{{- else -}}
{{- printf "%s-license" (include "nexus.fullname" .) -}}
{{- end -}}
{{- end -}}

{{/*
Resolved Keycloak realm, clientId, allowedClientIds, and URLs.
*/}}
{{- define "nexus.keycloakRealm" -}}
{{- if .Values.keycloak.enabled -}}
{{- .Values.keycloak.realm -}}
{{- else -}}
{{- .Values.externalKeycloak.realm -}}
{{- end -}}
{{- end -}}

{{- define "nexus.keycloakClientId" -}}
{{- if .Values.keycloak.enabled -}}
{{- .Values.keycloak.clientId -}}
{{- else -}}
{{- .Values.externalKeycloak.clientId -}}
{{- end -}}
{{- end -}}

{{- define "nexus.keycloakAllowedClientIds" -}}
{{- if .Values.keycloak.enabled -}}
{{- .Values.keycloak.allowedClientIds | default .Values.keycloak.clientId -}}
{{- else -}}
{{- .Values.externalKeycloak.allowedClientIds | default .Values.externalKeycloak.clientId -}}
{{- end -}}
{{- end -}}

{{- define "nexus.keycloakAdminClientId" -}}
{{- if .Values.keycloak.enabled -}}
{{- .Values.keycloak.adminClientId -}}
{{- else -}}
{{- .Values.externalKeycloak.adminClientId -}}
{{- end -}}
{{- end -}}

{{- define "nexus.keycloakIssuer" -}}
{{- if .Values.keycloak.enabled -}}
{{- printf "%s/realms/%s" (trimSuffix "/" .Values.keycloak.publicUrl) .Values.keycloak.realm -}}
{{- else -}}
{{- .Values.externalKeycloak.issuer -}}
{{- end -}}
{{- end -}}

{{- define "nexus.keycloakJwksUrl" -}}
{{- if .Values.keycloak.enabled -}}
{{- printf "http://%s-keycloak:8080/realms/%s/protocol/openid-connect/certs" (include "nexus.fullname" .) .Values.keycloak.realm -}}
{{- else -}}
{{- .Values.externalKeycloak.jwksUrl -}}
{{- end -}}
{{- end -}}

{{- define "nexus.keycloakAdminBaseUrl" -}}
{{- if .Values.keycloak.enabled -}}
{{- printf "http://%s-keycloak:8080" (include "nexus.fullname" .) -}}
{{- else -}}
{{- .Values.externalKeycloak.adminBaseUrl -}}
{{- end -}}
{{- end -}}

{{- define "nexus.keycloakPublicUrl" -}}
{{- if .Values.console.keycloakUrl -}}
{{- .Values.console.keycloakUrl -}}
{{- else if .Values.keycloak.enabled -}}
{{- .Values.keycloak.publicUrl -}}
{{- else -}}
{{- .Values.externalKeycloak.publicUrl -}}
{{- end -}}
{{- end -}}

{{/*
Fail-closed validation for wxnet tunnel and closed-network WIF settings.
*/}}
{{- define "nexus.validateTunnelAndWif" -}}
{{- $tunnel := .Values.nexus.tunnel | default dict -}}
{{- $wif := .Values.nexus.wif | default dict -}}
{{- if and $tunnel.adminEnabled (not $tunnel.enabled) -}}
{{- fail "nexus.tunnel.adminEnabled=true requires nexus.tunnel.enabled=true" -}}
{{- end -}}
{{- if $tunnel.enabled -}}
{{- if not $tunnel.existingSecret -}}
{{- fail "nexus.tunnel.existingSecret is required when nexus.tunnel.enabled=true" -}}
{{- end -}}
{{- $dataPort := int (default 8444 $tunnel.listenPort) -}}
{{- $internalPort := int (default 8446 $tunnel.internalListenPort) -}}
{{- if or (eq $dataPort 8080) (eq $internalPort 8080) -}}
{{- fail "nexus.tunnel listenPort and internalListenPort must not collide with HTTP port 8080" -}}
{{- end -}}
{{- if eq $dataPort $internalPort -}}
{{- fail "nexus.tunnel.listenPort and nexus.tunnel.internalListenPort must be distinct" -}}
{{- end -}}
{{- if $tunnel.adminEnabled -}}
{{- $adminPort := int (default 8445 $tunnel.adminListenPort) -}}
{{- if eq $adminPort 8080 -}}
{{- fail "nexus.tunnel.adminListenPort must not collide with HTTP port 8080" -}}
{{- end -}}
{{- if or (eq $adminPort $dataPort) (eq $adminPort $internalPort) -}}
{{- fail "nexus.tunnel.adminListenPort must be distinct from listenPort and internalListenPort" -}}
{{- end -}}
{{- end -}}
{{- end -}}
{{- $privDomains := $wif.allowedPrivateDomains | default list -}}
{{- $privCidrs := $wif.allowedPrivateCidrs | default list -}}
{{- if and (gt (len $privDomains) 0) (eq (len $privCidrs) 0) -}}
{{- fail "nexus.wif.allowedPrivateDomains requires nexus.wif.allowedPrivateCidrs to be set" -}}
{{- end -}}
{{- end -}}
