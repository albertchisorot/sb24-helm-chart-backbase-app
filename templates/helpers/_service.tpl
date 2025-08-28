{{- define "backbase-app.service-name" }}
{{- if (.Values.service.nameOverride | default "") }}
{{- .Values.service.nameOverride }}
{{- else }}
{{- include "backbase-app.fullname" . }}
{{- end -}}
{{- end -}}

{{- define "backbase-app.metadata-annotations" -}}
{{- $metadataAnnotations := mergeOverwrite (dict) (mergeOverwrite (dict) .Values.global.metadataAnnotations) (mergeOverwrite (dict) .Values.metadataAnnotations) -}}
{{- if $metadataAnnotations -}}
{{ tpl (toYaml $metadataAnnotations) . }}
{{- end -}}
{{- end -}}