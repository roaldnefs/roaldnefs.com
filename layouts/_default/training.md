# {{ .Title }}

> {{ .Description }}
{{ range .Params.lede }}
{{ . }}
{{ end }}
{{- range .Params.facts }}
- {{ .name }}: {{ .text }}
{{- end }}
{{ range .Params.workshops }}
## {{ .title }}

{{ .text | strings.TrimSpace }}

### What you'll learn
{{ range .learn }}
- {{ . }}
{{- end }}

### Who it's for
{{ range .audience }}
- {{ . }}
{{- end }}

{{ .prerequisites }}

### Format options

| Duration | Style | What's included |
|:----------|:--------|:-------------|
{{- range .formats }}
| **{{ with .url }}[{{ end }}{{ .name }}{{ with .url }}]({{ . }}){{ end }}** | {{ .style }} | {{ .text }} |
{{- end }}

{{ .note }}
{{ end }}
Try it first in the [playground]({{ "/playground/" | absURL }}): free, hands-on exercises you can do in your browser, each with hints, solutions and a score.
{{ with .Params.sessions }}
## {{ .title }}

{{ .text }}
{{ range .years | append .earlier }}
### {{ .year }}
{{ range .items }}
- {{ with .url }}[{{ end }}{{ .name }}{{ with .url }}]({{ . }}){{ end }}: {{ .text }}
{{- end }}
{{ end }}
{{- end }}
{{- with .Params.booking }}
## {{ .title }}

{{ .text | strings.TrimSpace }}
{{ end }}
{{- with .Params.faq }}
## Frequently asked questions
{{ range . }}
### {{ .question }}

{{ .answer }}
{{ end }}
{{- end -}}
