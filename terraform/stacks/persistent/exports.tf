output "shared_secret_ssm" {
  value = module.shared_secret
}

output "backup_buckets" {
  value = module.backup_bucket
}

output "frontend_sites" {
  value = {
    for name, distribution in aws_cloudfront_distribution.frontend : name => {
      bucket          = aws_s3_bucket.frontend[name].bucket
      distribution_id = distribution.id
      domain          = local.frontend_hosts[name]
    }
  }
}
