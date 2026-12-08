# Exports findings to S3 so they outlive GuardDuty's 90-day retention. The bucket policy and the
# key policy must both allow guardduty.amazonaws.com before this is created, or creation fails
resource "aws_guardduty_publishing_destination" "main" {
  detector_id      = var.detector_id
  destination_arn  = var.destination_arn
  kms_key_arn      = var.kms_key_arn
  destination_type = "S3"
}
