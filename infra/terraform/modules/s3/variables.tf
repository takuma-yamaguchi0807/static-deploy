variable "bucket_name" {
  type    = string
  default = "static-deploy"
}

variable "cloudfront_arn" {
  type        = string
  description = "バケットポリシーのSourceArn条件に使うCloudFrontのARN"
}