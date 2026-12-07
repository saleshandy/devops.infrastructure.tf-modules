variable "name" {
  type        = string
  description = "Rule name, unique per event bus"
}

variable "description" {
  type    = string
  default = null
}

variable "event_bus_name" {
  type        = string
  description = "Event bus the rule listens on"
  default     = "default"
}

variable "event_pattern" {
  type        = string
  description = "Event pattern JSON (build it with jsonencode). Set this or schedule_expression"
  default     = null
}

variable "schedule_expression" {
  type        = string
  description = "cron() or rate() expression, default bus only. Set this or event_pattern"
  default     = null
}

variable "state" {
  type    = string
  default = "ENABLED"

  validation {
    condition     = contains(["ENABLED", "DISABLED", "ENABLED_WITH_ALL_CLOUDTRAIL_MANAGEMENT_EVENTS"], var.state)
    error_message = "state must be ENABLED, DISABLED or ENABLED_WITH_ALL_CLOUDTRAIL_MANAGEMENT_EVENTS."
  }
}

variable "tags" {
  type = map(any)
  default = {
    Author : "Terraform"
  }
}
