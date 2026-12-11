# AWS S3 Bucket Versioning Module - v1

Turns on versioning for a bucket that already exists outside Terraform, such as a hand-made Terraform
state bucket. For buckets created with `s3_bucket/v3`, use its `versioning_configuration` input instead.

*Example*
```hcl
module "example_state_bucket_versioning" {
  source = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/s3_bucket_versioning/v1"
  bucket = "terraform-111111111111"
}
```

Pair it with `s3_bucket_lifecycle_configuration/v1` and `noncurrent_version_expiration_days` so old
versions don't pile up.
