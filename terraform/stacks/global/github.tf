module "service_gh_repository" {
  source = "../../modules/github_repository"

  for_each = local.services

  name                 = "${var.project_name}-${each.key}"
  description          = each.value.repo_description
  visibility           = each.value.visibility
  aws_region           = data.aws_region.current.name
  github_token         = var.github_token
  deploy_role_arn      = aws_iam_role.deploy.arn
  ecr_repo_url         = module.ecr_service[each.key].ecr_url
  infra_repo_full_name = "${var.github_org}/${var.infra_repo_name}"
  deploy_service       = each.key
}

module "frontends_gh_repository" {
  source = "../../modules/github_repository"

  for_each = local.frontends

  name                 = "${var.project_name}-${each.key}"
  description          = each.value.repo_description
  visibility           = each.value.visibility
  aws_region           = data.aws_region.current.name
  github_token         = var.github_token
  deploy_role_arn      = aws_iam_role.deploy.arn
  infra_repo_full_name = "${var.github_org}/${var.infra_repo_name}"
  deploy_service       = each.key
  is_frontend          = true
  extra_secrets = {
    ARTIFACT_BUCKET  = aws_s3_bucket.artifacts.bucket
    BUILD_OUTPUT_DIR = each.value.static_build_dir
    NODE_VERSION     = each.value.static_node_version
  }
}

module "lambda_gh_repository" {
  source = "../../modules/github_repository"

  for_each = local.lambdas

  name                 = "${var.project_name}-${each.key}-lmb"
  description          = each.value.repo_description
  visibility           = each.value.visibility
  aws_region           = data.aws_region.current.name
  github_token         = var.github_token
  deploy_role_arn      = aws_iam_role.deploy.arn
  ecr_repo_url         = module.ecr_lambda[each.key].ecr_url
  infra_repo_full_name = "${var.github_org}/${var.infra_repo_name}"
  deploy_service       = each.key
  is_lambda            = true
}

resource "github_actions_secret" "infra_deploy_role_arn" {
  repository  = var.infra_repo_name
  secret_name = "AWS_DEPLOY_ROLE_ARN"
  value       = aws_iam_role.deploy.arn
}
