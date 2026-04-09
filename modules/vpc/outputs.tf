output "network_name" {
  value       = module.vpc.network_name
  description = "The name of the VPC network"
}

output "subnets" {
  value       = module.vpc.subnets
  description = "The created subnets"
}
