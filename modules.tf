module "vpc" {
  source           = "./modules/vpc"
  project_id       = var.project_id
  network_name     = var.network_name
  region           = var.region
  subnets          = var.subnets
  tags             = var.tags
  secondary_ranges = var.secondary_ranges
}

module "gke-cluster" {
  source       = "./modules/gke-cluster"
  project_id   = var.project_id
  cluster_name = var.cluster_name
  k8s_version  = var.k8s_version
  network_name = module.vpc.network_name
  subnetwork   = var.subnets[0].subnet_name # Assuming the first subnet is the one to be used
  region       = var.region
  zones        = var.zones
  tags         = var.tags

  depends_on = [module.vpc]
}
