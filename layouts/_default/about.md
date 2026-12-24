# {{ .Title }}

> {{ .Description }}
{{ range .Params.lede }}
{{ . }}
{{ end -}}
{{ range .Params.facts }}
- {{ .name }}: {{ .text }}
{{- end }}
{{ range .Params.sections }}
## {{ .title }}
{{ with .text }}
{{ . | strings.TrimSpace }}
{{ end -}}
{{ if eq .style "companies" }}
{{ range site.Data.companies -}}
- [{{ .name }}]({{ .url }}): CTO. {{ .description }}
{{ end -}}
{{ end -}}
{{ if eq .style "list" }}
{{ range .items -}}
- [{{ .name }}]({{ .url }}): {{ .text }}
{{ end -}}
{{ end -}}
{{ end -}}
{{ with .Params.contact }}
## {{ .title }}

{{ .text }}
{{ end -}}
