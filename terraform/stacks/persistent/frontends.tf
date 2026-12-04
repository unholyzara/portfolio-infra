module "frontend" {
  source = "../../modules/frontend"

  for_each = local.frontend_sites

  project_name = var.project_name
  environment  = var.environment
  name         = each.key
  root_domain  = var.root_domain
  site_domain  = local.site_domain
  subdomain    = try(each.value["subdomain"], null)
  private      = try(each.value["frontend"].private, false)

  certificate_arn = aws_acm_certificate_validation.frontend.certificate_arn
}
