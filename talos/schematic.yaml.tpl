---
customization:
  systemExtensions:
    officialExtensions:
{{- range .Node.Data.systemExtensions }}
      - {{ . }}
{{- end }}

  extraKernelArgs:
    - -selinux                  # Disable SELinux (removes the default selinux=1)
    - audit=0                   # Disable kernel audit
    - intel_iommu=on            # PCI Passthrough
    - iommu=pt                  # PCI Passthrough
    - selinux=0                 # Disable SELinux
    - talos.auditd.disabled=1   # Disable Talos auditd (pair with audit=0)

    - net.ifnames=1
