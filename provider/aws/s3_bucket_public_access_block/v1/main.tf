# One bucket only; use s3_account_public_access_block for the whole account
resource "aws_s3_bucket_public_access_block" "main" {
  bucket                  = var.bucket
  block_public_acls       = var.block_public_acls
  ignore_public_acls      = var.ignore_public_acls
  block_public_policy     = var.block_public_policy
  restrict_public_buckets = var.restrict_public_buckets
}
