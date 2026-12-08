# One detector per account per region; creating a second one in the same region fails
resource "aws_guardduty_detector" "main" {
  enable                       = var.enable
  finding_publishing_frequency = var.finding_publishing_frequency

  tags = var.tags
}

# Protection plans are set here rather than through the detector's deprecated datasources block
resource "aws_guardduty_detector_feature" "main" {
  for_each = var.features

  detector_id = aws_guardduty_detector.main.id
  name        = each.key
  status      = each.value.status

  dynamic "additional_configuration" {
    for_each = each.value.additional_configuration
    content {
      name   = additional_configuration.key
      status = additional_configuration.value
    }
  }
}
