# ARCHIVE also stops matching findings from reaching EventBridge, so a broad filter silences alerts
resource "aws_guardduty_filter" "main" {
  detector_id = var.detector_id
  name        = var.name
  description = var.description
  action      = var.action
  rank        = var.rank

  finding_criteria {
    dynamic "criterion" {
      for_each = var.criteria
      content {
        field                 = criterion.value.field
        equals                = criterion.value.equals
        not_equals            = criterion.value.not_equals
        greater_than          = criterion.value.greater_than
        greater_than_or_equal = criterion.value.greater_than_or_equal
        less_than             = criterion.value.less_than
        less_than_or_equal    = criterion.value.less_than_or_equal
      }
    }
  }

  tags = var.tags
}
