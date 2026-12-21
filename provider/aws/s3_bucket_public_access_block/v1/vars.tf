variable "bucket" {
  type        = string
  description = "Name of the bucket"
}

variable "block_public_acls" {
  type        = bool
  description = "Reject new public ACLs on the bucket and its objects"
  default     = true
}

variable "ignore_public_acls" {
  type        = bool
  description = "Ignore public ACLs that already exist"
  default     = true
}

variable "block_public_policy" {
  type        = bool
  description = "Reject bucket policies that grant public access"
  default     = true
}

variable "restrict_public_buckets" {
  type        = bool
  description = "If the bucket policy is public, limit access to AWS services and this account"
  default     = true
}
