# Account-wide: covers every bucket in the account, current and future, whoever creates it
resource "aws_s3_account_public_access_block" "main" {
  block_public_acls       = var.block_public_acls
  ignore_public_acls      = var.ignore_public_acls
  block_public_policy     = var.block_public_policy
  restrict_public_buckets = var.restrict_public_buckets
}
