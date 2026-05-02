variable "github_repo" {
  type = string
  description = "GitHubのリポジトリ名"
}

variable "github_org" {
  type = string
  description = "GitHubの組織名"
}

variable "s3_bucket_arn" {
  type = string
  description = "S3バケットのARN"
}

variable "cloudfront_distribution_arn" {
  type = string
  description = "cloudfrontのARN"
}