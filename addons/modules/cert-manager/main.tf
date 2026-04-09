resource "helm_release" "cert_manager" {
  name             = "cert-manager"
  repository       = "https://charts.jetstack.io"
  chart            = "cert-manager"
  version          = "v1.19.2" 
  namespace        = "cert-manager"
  create_namespace = true

  set = [{
    name  = "installCRDs"
    value = "true"
    },
    {
      name  = "serviceAccount.annotations.iam\\.gke\\.io/gcp-service-account"
      value = google_service_account.cert_manager.email
  }]
}

resource "google_service_account" "cert_manager" {
  account_id   = "${var.cluster_name}-cert-manager"
  display_name = "Cert Manager service account for ${var.cluster_name}"
  project      = var.project_id
}

resource "google_project_iam_member" "cert_manager_dns_admin" {
  project = var.project_id
  role    = "roles/dns.admin"
  member  = "serviceAccount:${google_service_account.cert_manager.email}"
}

resource "google_service_account_iam_member" "cert_manager_workload_identity" {
  service_account_id = google_service_account.cert_manager.name
  role               = "roles/iam.workloadIdentityUser"

  member     = "serviceAccount:${var.project_id}.svc.id.goog[cert-manager/cert-manager]"
  depends_on = [helm_release.cert_manager]
}