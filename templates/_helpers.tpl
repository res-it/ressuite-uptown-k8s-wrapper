{{- define "chart-wrapper.labels" -}}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}

{{- define "chart-wrapper.admAppLabel" -}}
{{- default "uptown-adm" (get (index .Values.uptown "uptown-adm") "appLabel") -}}
{{- end -}}

{{- define "chart-wrapper.evAppLabel" -}}
{{- default "uptown-ev" (get (index .Values.uptown "uptown-ev") "appLabel") -}}
{{- end -}}

{{- define "chart-wrapper.taskAppLabel" -}}
{{- default "uptown-task" (get (index .Values.uptown "uptown-task") "appLabel") -}}
{{- end -}}
