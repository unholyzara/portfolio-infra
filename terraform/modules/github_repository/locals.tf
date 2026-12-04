locals {
  build_workflow  = var.is_frontend ? "build-frontend.yml" : "build.yml"
  deploy_workflow = var.is_frontend ? "deploy-frontend.yml" : var.is_lambda ? "deploy-lambda.yml" : "deploy-service.yml"

  secrets = merge({
    "AWS_REGION"           = var.aws_region,
    "AWS_DEPLOY_ROLE_ARN"  = var.deploy_role_arn,
    "INFRA_REPO_TOKEN"     = var.github_token,
    "INFRA_REPO_FULL_NAME" = var.infra_repo_full_name,
    "DEPLOY_SERVICE"       = var.deploy_service,
    "DEPLOY_WORKFLOW"      = local.deploy_workflow,
    "IS_LAMBDA"            = tostring(var.is_lambda),
  }, var.ecr_repo_url != "" ? { "ECR_REPO_URL" = var.ecr_repo_url } : {}, var.extra_secrets)

  workflow_templates_dir_path = "${path.module}/../config/templates/workflows"
  workflows = {
    build = {
      filename : "build.yml",
      template : local.build_workflow,
      commit_message : "chore: add build workflow"
    },
    pr_tests = {
      filename : "pr-tests.yml",
      template : "pr-tests.yml",
      commit_message : "chore: add PR tests workflow"
    }
  }
}
