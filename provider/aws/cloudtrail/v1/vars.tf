variable "name" {
  type        = string
  description = "Trail name. Also part of the trail ARN that bucket and key policies condition on"
}

variable "s3_bucket_name" {
  type        = string
  description = "Bucket the log files are written to"
}

variable "s3_key_prefix" {
  type        = string
  description = "Prefix under the bucket; logs land in <prefix>/AWSLogs/<account-id>/"
  default     = null
}

variable "is_multi_region_trail" {
  type        = bool
  description = "Log every region into this one trail"
  default     = true
}

variable "include_global_service_events" {
  type        = bool
  description = "Log IAM, STS and other global services. Keep true on exactly one trail to avoid duplicates"
  default     = true
}

variable "enable_log_file_validation" {
  type        = bool
  description = "Write signed digest files so tampering with or deleting log files can be proven"
  default     = true
}

variable "enable_logging" {
  type        = bool
  description = "false stops logging without deleting the trail"
  default     = true
}

variable "kms_key_arn" {
  type        = string
  description = "KMS key for SSE-KMS on log files. Its policy must let cloudtrail.amazonaws.com call GenerateDataKey. Null leaves the bucket's default encryption"
  default     = null
}

variable "cloud_watch_logs_group_arn" {
  type        = string
  description = "Log group to deliver to as well, ending in :*. Set with cloud_watch_logs_role_arn"
  default     = null
}

variable "cloud_watch_logs_role_arn" {
  type        = string
  description = "Role CloudTrail assumes to write to cloud_watch_logs_group_arn"
  default     = null
}

variable "read_write_type" {
  type        = string
  description = "Management events to log: All, ReadOnly or WriteOnly"
  default     = "All"

  validation {
    condition     = contains(["All", "ReadOnly", "WriteOnly"], var.read_write_type)
    error_message = "read_write_type must be All, ReadOnly or WriteOnly."
  }
}

variable "exclude_management_event_sources" {
  type        = list(string)
  description = "High-volume sources to leave out, e.g. kms.amazonaws.com, rdsdata.amazonaws.com"
  default     = []
}

variable "tags" {
  type = map(any)
  default = {
    Author : "Terraform"
  }
}
