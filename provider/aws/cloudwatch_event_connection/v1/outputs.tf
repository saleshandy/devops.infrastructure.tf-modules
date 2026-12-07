output "connection_name" {
  value = aws_cloudwatch_event_connection.main.name
}

output "connection_arn" {
  value = aws_cloudwatch_event_connection.main.arn
}

output "secret_arn" {
  description = "Secrets Manager secret EventBridge created for the auth values"
  value       = aws_cloudwatch_event_connection.main.secret_arn
}
