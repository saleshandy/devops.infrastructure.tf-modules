# For buckets not created by the s3_bucket module, e.g. a Terraform state bucket made by hand
resource "aws_s3_bucket_versioning" "main" {
  bucket = var.bucket

  versioning_configuration {
    status = var.status
  }
}
