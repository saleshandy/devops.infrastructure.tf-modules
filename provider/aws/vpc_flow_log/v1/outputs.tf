output "vpc_flow_log_id" {
  value = aws_flow_log.main.id
}

output "vpc_flow_log_arn" {
  value = aws_flow_log.main.arn
}
