# The bucket policy must allow CloudTrail to write before the trail is created, or creation fails
resource "aws_cloudtrail" "main" {
  name                          = var.name
  s3_bucket_name                = var.s3_bucket_name
  s3_key_prefix                 = var.s3_key_prefix
  is_multi_region_trail         = var.is_multi_region_trail
  include_global_service_events = var.include_global_service_events
  enable_log_file_validation    = var.enable_log_file_validation
  enable_logging                = var.enable_logging
  kms_key_id                    = var.kms_key_arn
  cloud_watch_logs_group_arn    = var.cloud_watch_logs_group_arn
  cloud_watch_logs_role_arn     = var.cloud_watch_logs_role_arn

  event_selector {
    read_write_type                  = var.read_write_type
    include_management_events        = true
    exclude_management_event_sources = var.exclude_management_event_sources
  }

  tags = var.tags
}
