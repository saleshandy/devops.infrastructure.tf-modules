output "guardduty_filter_name" {
  value = aws_guardduty_filter.main.name
}

output "guardduty_filter_arn" {
  value = aws_guardduty_filter.main.arn
}
