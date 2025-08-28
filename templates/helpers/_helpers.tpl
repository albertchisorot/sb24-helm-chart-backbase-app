{{/* vim: set filetype=mustache: */}}
{{/*
Docker image tag
*/}}
{{- define "backbase-app.image-tag" -}}
{{- if .Values.app.image.tagFrom }}
{{- if hasKey .Values.global .Values.app.image.tagFrom }}
{{- printf "%s" (index .Values.global .Values.app.image.tagFrom) -}}
{{- else }}
{{- fail "Specified .Values.global key name for docker image tag does not exist!" -}}
{{- end -}}
{{- else -}}
{{- $imageSettings := mergeOverwrite (dict) (mergeOverwrite (dict) .Values.global.app.image) (mergeOverwrite (dict) .Values.app.image) -}}
{{- printf "%s" (default "latest" $imageSettings.tag) -}}
{{- end -}}
{{- end -}}

{{/*
Docker image reference
*/}}
{{- define "backbase-app.image-ref" -}}
{{- $imageSettings := mergeOverwrite (dict) (mergeOverwrite (dict) .Values.global.app.image) (mergeOverwrite (dict) .Values.app.image) -}}
{{- $appImageRepository := default "backbase/application" .Values.app.image.repository -}}
{{- if $imageSettings.registry -}}
{{- printf "%s/%s:%s" $imageSettings.registry $appImageRepository ( include "backbase-app.image-tag" . ) -}}
{{- else -}}
{{- printf "%s:%s" $appImageRepository ( include "backbase-app.image-tag" . ) -}}
{{- end -}}
{{- end -}}

{{- define "backbase-app.image-pullpolicy" -}}
{{- $imageSettings := mergeOverwrite (dict) (mergeOverwrite (dict) .Values.global.app.image) (mergeOverwrite (dict) .Values.app.image) -}}
{{- printf "%s" $imageSettings.pullPolicy -}}
{{- end -}}

{{/*
Kubernetes nodeSelector
*/}}
{{- define "backbase-app.nodeselector" -}}
{{- $nodeSelector := mergeOverwrite (dict) (mergeOverwrite (dict) .Values.global.nodeSelector) (mergeOverwrite (dict) .Values.nodeSelector) -}}
{{- with $nodeSelector }}
{{- toYaml . }}
{{- end }}
{{- end -}}

{{/*
Kubernetes Storage Class
*/}}
{{- define "backbase-app.persistence.storage-class" -}}
{{ printf "%s" ( .Values.persistence.storageClass | default .Values.global.persistence.storageClass ) }}
{{- end -}}

{{/*
Kubernetes resources
*/}}
{{- define "backbase-app.kubernetes-resources" -}}
requests:
  cpu: {{ .Values.app.resources.cpu.minShares }}m
  memory: {{ .Values.app.resources.memory.ram }}Mi
limits:
  cpu: {{ .Values.app.resources.cpu.maxShares }}m
  memory: {{ add .Values.app.resources.memory.ram .Values.app.resources.memory.containerReserve }}Mi
{{- end -}}
