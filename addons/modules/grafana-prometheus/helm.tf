resource "helm_release" "kube_prometheus" {
  name       = "kube-prometheus-stack"
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  namespace  = "kube-system"
  version    = "61.0.0"

  values = [
    <<EOF
grafana:
  adminPassword: "admin" 
  service:
    type: ClusterIP
prometheus:
  prometheusSpec:
    serviceMonitorSelectorNilUsesHelmValues: false
    serviceMonitorSelector: {}
    serviceMonitorNamespaceSelector: {}
EOF
  ]


  set = [
    {
      name  = "grafana.adminPassword"
      value = var.grafana_admin_password
  }]
}
