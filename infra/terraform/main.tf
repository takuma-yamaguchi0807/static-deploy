# ① まず CloudFront を作成（S3 バケットのドメイン名を渡す）
module "cloudfront" {
  source = "./modules/cloudfront"

  bucket_arn                  = module.s3.bucket_arn
  bucket_regional_domain_name = module.s3.bucket_domain_name
}

# ② S3 バケット + バケットポリシーを作成
#    バケットポリシーは CloudFront の ARN が必要なため module.cloudfront に依存する
module "s3" {
  source = "./modules/s3"

  bucket_name    = var.bucket_name
  cloudfront_arn = module.cloudfront.arn
}

# ③ GitHub Actions 用 IAM Role を作成
module "iam" {
  source = "./modules/iam"

  github_org                  = var.github_org
  github_repo                 = var.github_repo
  s3_bucket_arn               = module.s3.bucket_arn
  cloudfront_distribution_arn = module.cloudfront.arn
}
