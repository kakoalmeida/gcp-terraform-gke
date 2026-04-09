module "cert-manager" {
  source       = "./modules/cert-manager"
  cluster_name = var.cluster_name
  project_id   = var.project_id
}

module "argocd" {
  source = "./modules/argocd"
}

module "grafana-prometheus" {
  source                 = "./modules/grafana-prometheus"
  grafana_admin_password = var.grafana_admin_password
}