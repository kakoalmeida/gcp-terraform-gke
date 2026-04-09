output "network_name" {
  description = "The name of the VPC"
  value       = module.vpc.network_name
}

output "subnets" {
  value = module.vpc.subnets
}

output "cluster_name" {
  value = module.gke-cluster.cluster_name
}

output "cluster_endpoint" {
  value     = module.gke-cluster.cluster_endpoint
  sensitive = true
}

output "cluster_ca_certificate" {
  value     = module.gke-cluster.cluster_ca_certificate
  sensitive = true
}

output "identity_provider" {
  value = module.gke-cluster.identity_provider
}
