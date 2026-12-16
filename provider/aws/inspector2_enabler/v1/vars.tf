variable "account_ids" {
  type        = list(string)
  description = "Accounts to turn Inspector on for; null means the current account"
  default     = null
}

variable "resource_types" {
  type        = list(string)
  description = "Scan types to turn on: ECR, EC2, LAMBDA, LAMBDA_CODE, CODE_REPOSITORY. Each is billed separately"

  validation {
    condition     = length(var.resource_types) > 0 && alltrue([for t in var.resource_types : contains(["ECR", "EC2", "LAMBDA", "LAMBDA_CODE", "CODE_REPOSITORY"], t)])
    error_message = "resource_types must be a non-empty list of ECR, EC2, LAMBDA, LAMBDA_CODE or CODE_REPOSITORY."
  }
}
