variable "project_id" {
  type        = string
  description = "Project associated to VPC"
}

variable "network_name" {
  type        = string
  description = "Name of the VPC network"
}

variable "region" {
  type        = string
  description = "Region for the VPC"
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

variable "secondary_ranges" {
  type = map(list(object({
    range_name    = string
    ip_cidr_range = string
  })))
  description = "Secondary ranges that will be used in some of the subnets"
  default     = {}
}

variable "tags" {
  type        = map(any)
  description = "Tags to map resources"
  default     = {}
}
