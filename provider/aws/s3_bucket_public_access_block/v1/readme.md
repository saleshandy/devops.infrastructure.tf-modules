# AWS S3 Bucket Public Access Block Module - v1

Turns on S3 Block Public Access for one bucket. All four settings default to on, so the bucket
stays private even if a bucket policy or ACL tries to open it.

*Example*
```hcl
module "example_bucket_public_access_block" {
  source = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/s3_bucket_public_access_block/v1"
  bucket = module.example_bucket.s3_bucket_bucket
}
```

For every bucket in an account at once, use `s3_account_public_access_block` instead. Policies that
grant access to a named AWS account or an AWS service principal are not public and keep working.
