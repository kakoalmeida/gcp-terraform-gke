variable "project_id" {
  type        = string
  description = "GCP project ID."
}

variable "region" {
  type        = string
  description = "GCP region."
}

variable "cluster_name" {
  type = string
}

variable "grafana_admin_password" {
  type = string
}