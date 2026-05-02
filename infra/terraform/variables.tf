variable "github_org" {
  type        = string
  description = "GitHubの組織名またはユーザー名"
}

variable "github_repo" {
  type        = string
  description = "GitHubのリポジトリ名"
}

variable "bucket_name" {
  type        = string
  default     = "static-deploy"
  description = "S3バケット名"
}
