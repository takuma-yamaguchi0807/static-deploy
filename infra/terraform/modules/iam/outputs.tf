output "role_arn" {
  value = aws_iam_role.github_actions.arn
  description = "GHAがASSUME_ROLEを設定するARN"
}