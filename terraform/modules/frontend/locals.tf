locals {
  origin_domain = "origin.${var.site_domain}"
  host          = var.subdomain == null ? var.site_domain : "${var.subdomain}.${var.site_domain}"

  frontend_aliases = var.subdomain == null ? [local.host, "www.${local.host}"] : [local.host]
}
