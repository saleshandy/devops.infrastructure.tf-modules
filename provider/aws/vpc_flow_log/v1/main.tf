# The bucket policy must allow delivery.logs.amazonaws.com before this is created, or delivery fails
resource "aws_flow_log" "main" {
  vpc_id                   = var.vpc_id
  traffic_type             = var.traffic_type
  log_destination_type     = "s3"
  log_destination          = var.log_destination
  log_format               = var.log_format
  max_aggregation_interval = var.max_aggregation_interval

  destination_options {
    file_format                = var.file_format
    hive_compatible_partitions = var.hive_compatible_partitions
    per_hour_partition         = var.per_hour_partition
  }

  tags = var.tags
}
