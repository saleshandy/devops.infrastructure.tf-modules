# The bucket and key policies must allow guardduty.amazonaws.com before this is created, or creation fails
resource "aws_guardduty_publishing_destination" "main" {
  detector_id      = var.detector_id
  destination_arn  = var.destination_arn
  kms_key_arn      = var.kms_key_arn
  destination_type = "S3"
}
