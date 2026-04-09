variable "project_id" {
  type        = string
  description = "GCP project ID to deploy resources in."
}

variable "region" {
  type        = string
  default     = "us-central1"
  description = "GCP region to deploy resources in."
}

variable "zones" {
  type        = list(string)
  default     = ["us-central1-a", "us-central1-b"]
  description = "GCP zones to deploy resources in."
}

variable "network_name" {
  type        = string
  default     = "gke-network"
  description = "Name of the VPC network"
}

variable "subnets" {
  type = list(object({
    subnet_name           = string
    subnet_ip             = string
    subnet_region         = string
    subnet_private_access = optional(string)
    subnet_flow_logs      = optional(string)
    description           = optional(string)
  }))
  description = "List of subnets to create"
}

variable "project_name" {
  type        = string
  description = "Project name for tagging resources"
}

variable "tags" {
  type        = map(any)
  description = "Tags to map resources"
}

variable "cluster_name" {
  type        = string
  description = "Cluster name for tagging resources"
  default     = "gke-cluster"
}

variable "k8s_version" {
  type        = string
  default     = "1.34"
  description = "K8s version"
}

variable "secondary_ranges" {
  type = map(list(object({
    range_name    = string
    ip_cidr_range = string
  })))
  description = "Secondary IP ranges for subnets"
  default     = {}
}