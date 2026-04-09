module "gke" {
  source  = "terraform-google-modules/kubernetes-engine/google"
  version = "~> 33.0"

  project_id               = var.project_id
  name                     = var.cluster_name
  region                   = var.region
  zones                    = var.zones
  network                  = var.network_name
  subnetwork               = var.subnetwork
  kubernetes_version       = var.k8s_version
  remove_default_node_pool = true
  initial_node_count       = 1
  node_pools_oauth_scopes = {
    all = [
      "https://www.googleapis.com/auth/cloud-platform",
    ]
  }

  ip_range_pods     = "pod-range"
  ip_range_services = "service-range"

  node_pools_resource_labels = {
    all = {}
    "node-pool-v1" = {
      "goog-gke-node-pool-provisioning-model" = "on-demand"
    }
  }

  node_pools = [
    {
      name         = "node-pool-v1"
      machine_type = "e2-standard-2"
      min_count    = 1
      max_count    = 3
      spot         = false
      auto_repair  = true
      auto_upgrade = true

      cpu_cfs_quota  = false
      pod_pids_limit = 0

    },
  ]

  deletion_protection     = false
  cluster_resource_labels = var.tags

}
