locals {
  services_dir         = "${path.module}/../../../services"
  service_config_files = fileset(local.services_dir, "*/config.yml")

  services_data = {
    for config_file in local.service_config_files :
    split("/", config_file)[0] => yamldecode(file("${local.services_dir}/${config_file}"))
  }
  microservices = {
    for name, microservice in local.services_data :
    name => microservice
    if try(microservice["deployable"], false) || try(microservice["backup"], false)
  }
  backup_lambdas = {
    for name, lmb in local.services_data :
    name => lmb
    if try(lmb["backup"], false)
  }

  frontend_sites = {
    for name, site in local.services_data :
    name => site
    if try(site["frontend"], null) != null
  }

  site_domain   = var.subdomain != null ? "${var.subdomain}.${var.root_domain}" : var.root_domain
  origin_domain = "origin.${local.site_domain}"

  frontend_hosts = {
    for name, site in local.frontend_sites :
    name => try(site["subdomain"], null) != null ? "${site["subdomain"]}.${local.site_domain}" : local.site_domain
  }

  frontend_aliases = {
    for name, host in local.frontend_hosts :
    name => try(local.frontend_sites[name]["subdomain"], null) == null ? [host, "www.${host}"] : [host]
  }

  shared_secrets_file = yamldecode(file("${path.module}/../../config/secrets.yml"))
  ssm_parameters      = local.shared_secrets_file
}
