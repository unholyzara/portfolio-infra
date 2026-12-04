locals {
  origin_domain = "origin.${var.site_domain}"

  frontend_aliases = var.subdomain == null ? [host, "www.${host}"] : [host]
}
