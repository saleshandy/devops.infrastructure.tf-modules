# One customer-managed recorder per account per region; records configuration changes to S3
resource "aws_config_configuration_recorder" "main" {
  name     = var.name
  role_arn = var.role_arn

  recording_group {
    all_supported                 = length(var.excluded_resource_types) == 0
    include_global_resource_types = length(var.excluded_resource_types) == 0 ? var.include_global_resource_types : false

    dynamic "exclusion_by_resource_types" {
      for_each = length(var.excluded_resource_types) == 0 ? [] : [var.excluded_resource_types]
      content {
        resource_types = exclusion_by_resource_types.value
      }
    }

    dynamic "recording_strategy" {
      for_each = length(var.excluded_resource_types) == 0 ? [] : ["EXCLUSION_BY_RESOURCE_TYPES"]
      content {
        use_only = recording_strategy.value
      }
    }
  }

  recording_mode {
    recording_frequency = var.recording_frequency

    dynamic "recording_mode_override" {
      for_each = var.recording_mode_overrides
      content {
        description         = recording_mode_override.value.description
        recording_frequency = recording_mode_override.value.recording_frequency
        resource_types      = recording_mode_override.value.resource_types
      }
    }
  }
}

resource "aws_config_delivery_channel" "main" {
  name           = var.name
  s3_bucket_name = var.s3_bucket_name
  s3_key_prefix  = var.s3_key_prefix
  s3_kms_key_arn = var.s3_kms_key_arn
  sns_topic_arn  = var.sns_topic_arn

  snapshot_delivery_properties {
    delivery_frequency = var.snapshot_delivery_frequency
  }

  depends_on = [aws_config_configuration_recorder.main]
}

# Recording starts only once the delivery channel exists
resource "aws_config_configuration_recorder_status" "main" {
  name       = aws_config_configuration_recorder.main.name
  is_enabled = var.is_enabled

  depends_on = [aws_config_delivery_channel.main]
}
