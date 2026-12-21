{{/*
Expand the name of the chart.
*/}}
{{- define "postiz-stack.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
For the release "postiz" and the chart "postiz-stack" this is "postiz-postiz-stack".
*/}}
{{- define "postiz-stack.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "postiz-stack.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "postiz-stack.labels" -}}
helm.sh/chart: {{ include "postiz-stack.chart" . }}
{{ include "postiz-stack.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "postiz-stack.selectorLabels" -}}
app.kubernetes.io/name: {{ include "postiz-stack.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Component labels
Usage: {{ include "postiz-stack.componentLabels" (dict "context" . "component" "database") }}
*/}}
{{- define "postiz-stack.componentLabels" -}}
{{ include "postiz-stack.labels" .context }}
app.kubernetes.io/component: {{ .component }}
{{- end }}

{{/*
Component selector labels (pod selectors must not carry the chart version)
Usage: {{ include "postiz-stack.componentSelectorLabels" (dict "context" . "component" "redis") }}
*/}}
{{- define "postiz-stack.componentSelectorLabels" -}}
{{ include "postiz-stack.selectorLabels" .context }}
app.kubernetes.io/component: {{ .component }}
{{- end }}

{{/*
Address of the Temporal frontend service rendered by the temporal subchart
(its fullname is "<release>-temporal", the component suffix is "-frontend").
Checked against `helm template`: release "postiz" gives postiz-temporal-frontend:7233.
*/}}
{{- define "postiz-stack.temporal.address" -}}
{{- printf "%s-temporal-frontend:7233" .Release.Name }}
{{- end }}

{{/*
Database fullname helper
*/}}
{{- define "postiz-stack.database.fullname" -}}
{{- printf "%s-db" (include "postiz-stack.fullname" .) }}
{{- end }}
