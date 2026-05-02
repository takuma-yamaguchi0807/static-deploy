output "distribution_id" {
  value = aws_cloudfront_distribution.web.id
}

output "domain_name" {
  value = aws_cloudfront_distribution.web.domain_name
}

output "arn" {
  value = aws_cloudfront_distribution.web.arn
}

output "origin_access_control_id" {
  value = aws_cloudfront_origin_access_control.web.id
}