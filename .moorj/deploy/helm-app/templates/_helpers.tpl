{{/*
Chart metadata helpers.
*/}}

{{- define "moorj-app.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "moorj-app.namespace" -}}
{{- .Release.Namespace | quote -}}
{{- end -}}