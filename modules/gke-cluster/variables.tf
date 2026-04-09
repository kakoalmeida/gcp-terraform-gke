variable "project_id" {
  type        = string
  description = "The project ID to host the cluster in"
}

variable "cluster_name" {
  type        = string
  description = "GKE cluster name"
}

variable "k8s_version" {
  type        = string
  default     = "1.28"
  description = "K8s version - check GCP GKE versions supported"
}

variable "network_name" {
  type        = string
  description = "VPC name for GKE"
}

variable "subnetwork" {
  type        = string
  description = "Subnet name for GKE"
}

variable "tags" {
  type        = map(any)
  description = "Tags to map resources"
  default     = {}
}

variable "region" {
  type        = string
  description = "The region to host the cluster in"
}

variable "zones" {
  type        = list(string)
  description = "The zones to host the cluster in"
}
