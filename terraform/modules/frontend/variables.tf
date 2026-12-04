variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "name" {
  type = string
}

variable "root_domain" {
  type = string
}

variable "site_domain" {
  type = string
}

variable "subdomain" {
  type = string

  nullable = true
}

variable "private" {
  description = "Adds noindex and frame-deny headers (backoffice)."
  type        = bool
  default     = false
}

variable "certificate_arn" {
  description = "Validated ACM certificate (us-east-1) covering the site aliases."
  type        = string
}
