variable "name" {
  type        = string
  description = "Recorder and delivery channel name"
  default     = "default"
}

variable "role_arn" {
  type        = string
  description = "Role Config assumes to read resources and write to the bucket: AWS_ConfigRole plus s3:PutObject on the bucket (and KMS if the bucket uses SSE-KMS)"
}

variable "is_enabled" {
  type        = bool
  description = "false stops recording; history already delivered is kept"
  default     = true
}

variable "include_global_resource_types" {
  type        = bool
  description = "Record IAM users, roles, groups and policies. Turn on in one region only, or each region bills for them"
  default     = true
}

variable "excluded_resource_types" {
  type        = list(string)
  description = "Resource types not recorded, e.g. [\"AWS::EC2::NetworkInterface\"]. Empty records every supported type. Global IAM types are then left out too"
  default     = []
}

variable "recording_frequency" {
  type        = string
  description = "CONTINUOUS records every change; DAILY records at most one item per resource per day"
  default     = "CONTINUOUS"

  validation {
    condition     = contains(["CONTINUOUS", "DAILY"], var.recording_frequency)
    error_message = "recording_frequency must be CONTINUOUS or DAILY."
  }
}

variable "recording_mode_overrides" {
  type = list(object({
    description         = optional(string)
    recording_frequency = string
    resource_types      = list(string)
  }))
  description = "Different frequency for some types, e.g. DAILY for high-churn network interfaces"
  default     = []

  validation {
    condition     = alltrue([for o in var.recording_mode_overrides : contains(["CONTINUOUS", "DAILY"], o.recording_frequency)])
    error_message = "Each override recording_frequency must be CONTINUOUS or DAILY."
  }
}

variable "s3_bucket_name" {
  type        = string
  description = "Bucket the configuration history and snapshots are delivered to"
}

variable "s3_key_prefix" {
  type    = string
  default = null
}

variable "s3_kms_key_arn" {
  type        = string
  description = "KMS key Config encrypts delivered objects with; null uses the bucket default"
  default     = null
}

variable "sns_topic_arn" {
  type    = string
  default = null
}

variable "snapshot_delivery_frequency" {
  type        = string
  description = "How often a full configuration snapshot is written to the bucket"
  default     = "TwentyFour_Hours"

  validation {
    condition     = contains(["One_Hour", "Three_Hours", "Six_Hours", "Twelve_Hours", "TwentyFour_Hours"], var.snapshot_delivery_frequency)
    error_message = "snapshot_delivery_frequency must be One_Hour, Three_Hours, Six_Hours, Twelve_Hours or TwentyFour_Hours."
  }
}
