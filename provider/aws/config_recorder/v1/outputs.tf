output "config_recorder_name" {
  value = aws_config_configuration_recorder.main.name
}

output "config_delivery_channel_name" {
  value = aws_config_delivery_channel.main.name
}

# Security Hub controls depend on the recorder being on; use this in depends_on
output "config_recorder_status_id" {
  value = aws_config_configuration_recorder_status.main.id
}
