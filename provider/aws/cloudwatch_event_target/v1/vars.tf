variable "rule" {
  type        = string
  description = "Name of the rule this target belongs to"
}

variable "event_bus_name" {
  type    = string
  default = "default"
}

variable "target_id" {
  type        = string
  description = "Target ID, unique per rule"
}

variable "arn" {
  type        = string
  description = "Target ARN: Lambda, SNS, SQS, API destination, another bus, ..."
}

variable "role_arn" {
  type        = string
  description = "Role EventBridge assumes to reach the target. Required for API destinations, Kinesis, ECS and cross-bus targets"
  default     = null
}

variable "input" {
  type        = string
  description = "Constant JSON sent instead of the event. Don't combine with input_transformer"
  default     = null
}

variable "input_transformer" {
  type = object({
    input_paths    = optional(map(string), {})
    input_template = string
  })
  description = "input_paths maps variable names to JSONPaths in the event; input_template builds the payload from <variable> placeholders. Values are inserted as-is, so a double quote in a value breaks a JSON template"
  default     = null
}

variable "retry_policy" {
  type = object({
    maximum_event_age_in_seconds = optional(number)
    maximum_retry_attempts       = optional(number)
  })
  description = "null keeps the AWS default (24 hours, 185 attempts)"
  default     = null
}

variable "dead_letter_arn" {
  type        = string
  description = "SQS queue that receives events still failing after retries"
  default     = null
}
