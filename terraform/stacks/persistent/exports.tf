output "shared_secret_ssm" {
  value = module.shared_secret
}

output "backup_buckets" {
  value = module.backup_bucket
}

output "frontend_sites" {
  value = {
    for name, site in module.frontend : name => {
      bucket          = site.bucket
      distribution_id = site.distribution_id
      domain          = site.domain
    }
  }
}
