locals {
  services_dir         = "${path.module}/../../../services"
  service_config_files = fileset(local.services_dir, "*/config.yml")
  services_data = {
    for config_file in local.service_config_files :
    split("/", config_file)[0] => yamldecode(file("${local.services_dir}/${config_file}"))
  }

  services = {
    for name, service in local.services_data :
    name => merge(
      { name = name },
      service["repository-info"],
    )
    if try(service["repository-info"].deployable, false) && !try(service["lambda"], false) && try(service["frontend"], null) == null
  }

  frontends = {
    for name, frontend in local.services_data :
    name => merge(
      { name = name },
      frontend["repository-info"],
      {
        static_build_dir    = try(frontend["frontend"].build_dir, "")
        static_node_version = try(frontend["frontend"].node_version, "")
      }
    )
    if try(frontend["repository-info"].deployable, false) && !try(frontend["lambda"], false) && try(frontend["frontend"], null) != null
  }

  lambdas = {
    for name, lambda in local.services_data :
    name => merge(
      { name = lambda },
      lambda["repository-info"]
    )
    if try(lambda["lambda"], false) && try(lambda["frontend"], null) == null
  }
}
