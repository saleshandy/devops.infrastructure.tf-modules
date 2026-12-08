variable "detector_id" {
  type        = string
  description = "GuardDuty detector ID in the region"
}

variable "destination_arn" {
  type        = string
  description = "ARN of the bucket, optionally with a prefix: arn:aws:s3:::bucket or arn:aws:s3:::bucket/prefix"
}

variable "kms_key_arn" {
  type        = string
  description = "KMS key GuardDuty encrypts exported findings with; required by GuardDuty. Its policy must let guardduty.amazonaws.com call GenerateDataKey"
}
