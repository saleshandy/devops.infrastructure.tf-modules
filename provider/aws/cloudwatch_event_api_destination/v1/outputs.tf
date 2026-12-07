output "api_destination_name" {
  value = aws_cloudwatch_event_api_destination.main.name
}

output "api_destination_arn" {
  value = aws_cloudwatch_event_api_destination.main.arn
}
