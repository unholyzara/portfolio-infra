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
  type = bool
}
