variable "enable" {
  type        = bool
  description = "false suspends the detector: no new findings, existing ones are kept"
  default     = true
}

variable "finding_publishing_frequency" {
  type        = string
  description = "How often updates to existing findings reach EventBridge. New findings are sent within about 5 minutes regardless"
  default     = "SIX_HOURS"

  validation {
    condition     = contains(["FIFTEEN_MINUTES", "ONE_HOUR", "SIX_HOURS"], var.finding_publishing_frequency)
    error_message = "finding_publishing_frequency must be FIFTEEN_MINUTES, ONE_HOUR or SIX_HOURS."
  }
}

variable "features" {
  type = map(object({
    status                   = optional(string, "ENABLED")
    additional_configuration = optional(map(string), {})
  }))
  description = "Protection plans keyed by feature name, e.g. { EKS_AUDIT_LOGS = {}, RUNTIME_MONITORING = { additional_configuration = { EKS_ADDON_MANAGEMENT = \"ENABLED\" } } }. Set RUNTIME_MONITORING or EKS_RUNTIME_MONITORING, not both. A feature left out keeps whatever GuardDuty set when the detector was created"
  default     = {}

  validation {
    condition     = alltrue([for f in values(var.features) : contains(["ENABLED", "DISABLED"], f.status)])
    error_message = "Each feature status must be ENABLED or DISABLED."
  }

  validation {
    condition     = !(contains(keys(var.features), "RUNTIME_MONITORING") && contains(keys(var.features), "EKS_RUNTIME_MONITORING"))
    error_message = "Set RUNTIME_MONITORING or EKS_RUNTIME_MONITORING, not both."
  }
}

variable "tags" {
  type = map(any)
  default = {
    Author : "Terraform"
  }
}
