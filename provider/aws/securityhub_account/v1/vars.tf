variable "standards" {
  type        = list(string)
  description = "Regional standards to subscribe to, as the part of the ARN after '::', e.g. \"standards/aws-foundational-security-best-practices/v/1.0.0\" or \"standards/cis-aws-foundations-benchmark/v/3.0.0\""
  default     = ["standards/aws-foundational-security-best-practices/v/1.0.0"]
}

variable "auto_enable_controls" {
  type        = bool
  description = "Turn on new controls automatically when AWS adds them to a subscribed standard"
  default     = true
}

variable "control_finding_generator" {
  type        = string
  description = "SECURITY_CONTROL gives one finding per control across standards; STANDARD_CONTROL gives one per standard"
  default     = "SECURITY_CONTROL"

  validation {
    condition     = contains(["SECURITY_CONTROL", "STANDARD_CONTROL"], var.control_finding_generator)
    error_message = "control_finding_generator must be SECURITY_CONTROL or STANDARD_CONTROL."
  }
}
