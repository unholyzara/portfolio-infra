variable "environment" {
  type = string
}

variable "aws_region" {
  type = string
}

variable "project_name" {
  type = string
}

variable "infra_repo_name" {
  type        = string
  description = "Infra repository name"
}

variable "root_domain" {
  description = "Root domain name managed in Route 53."
  type        = string
}

variable "subdomain" {
  description = "Subdomain prefix for the environment (e.g. beta). Null for prd."
  type        = string
  default     = null
}
