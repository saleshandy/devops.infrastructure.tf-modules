output "securityhub_account_arn" {
  value = aws_securityhub_account.main.arn
}

output "securityhub_standards_subscription_arns" {
  value = { for k, s in aws_securityhub_standards_subscription.main : k => s.id }
}
