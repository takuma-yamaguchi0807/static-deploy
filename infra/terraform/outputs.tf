output "cloudfront_url" {
  value       = "https://${module.cloudfront.domain_name}"
  description = "静的サイトのURL"
}

output "cloudfront_distribution_id" {
  value       = module.cloudfront.distribution_id
  description = "GitHub Actions Variables: CLOUDFRONT_DISTRIBUTION_ID に設定する値"
}

output "iam_role_arn" {
  value       = module.iam.role_arn
  description = "GitHub Actions Variables: AWS_ROLE_ARN に設定する値"
}

output "s3_bucket_name" {
  value       = var.bucket_name
  description = "GitHub Actions Variables: S3_BUCKET に設定する値"
}
