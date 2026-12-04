resource "aws_ssm_parameter" "frontend_bucket" {
  name  = "/${var.project_name}/${var.environment}/frontend/${var.name}/bucket"
  type  = "String"
  value = aws_s3_bucket.frontend.bucket
}

resource "aws_ssm_parameter" "frontend_distribution_id" {
  name  = "/${var.project_name}/${var.environment}/frontend/${var.name}/distribution-id"
  type  = "String"
  value = aws_cloudfront_distribution.frontend.id
}
