---
machine:
  # talos-logs-relay listens here on the host network.
  logging:
    destinations:
      - endpoint: tcp://127.0.0.1:6050/
        format: json_lines
        extraTags:
          node: {{ .Node.Host }}

---
apiVersion: v1alpha1
kind: KmsgLogConfig
name: talos-logs-relay
url: tcp://127.0.0.1:6050/
extraTags:
  node: '{{ .Node.Host }}'
