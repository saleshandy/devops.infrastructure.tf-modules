variable "vpc_id" {
  type        = string
  description = "VPC to capture traffic for"
}

variable "traffic_type" {
  type        = string
  description = "Traffic to log: ACCEPT, REJECT or ALL"
  default     = "REJECT"

  validation {
    condition     = contains(["ACCEPT", "REJECT", "ALL"], var.traffic_type)
    error_message = "traffic_type must be ACCEPT, REJECT or ALL."
  }
}

variable "log_destination" {
  type        = string
  description = "ARN of the bucket, optionally with a prefix: arn:aws:s3:::bucket or arn:aws:s3:::bucket/prefix"
}

variable "log_format" {
  type        = string
  description = "Custom record format, e.g. \"$${version} $${srcaddr} $${dstaddr}\". null uses the AWS default format"
  default     = null
}

variable "max_aggregation_interval" {
  type        = number
  description = "Seconds a flow is aggregated before a record is written: 60 or 600"
  default     = 600

  validation {
    condition     = contains([60, 600], var.max_aggregation_interval)
    error_message = "max_aggregation_interval must be 60 or 600."
  }
}

variable "file_format" {
  type        = string
  description = "Log file format in S3: plain-text or parquet"
  default     = "plain-text"

  validation {
    condition     = contains(["plain-text", "parquet"], var.file_format)
    error_message = "file_format must be plain-text or parquet."
  }
}

variable "hive_compatible_partitions" {
  type        = bool
  description = "Use Hive-compatible S3 prefixes (key=value), for Athena partition discovery"
  default     = false
}

variable "per_hour_partition" {
  type        = bool
  description = "Partition logs by hour instead of by day"
  default     = false
}

variable "tags" {
  type        = map(string)
  description = "Tags for the flow log"
  default     = {}
}
