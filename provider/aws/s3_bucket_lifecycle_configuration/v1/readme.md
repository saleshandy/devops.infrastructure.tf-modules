# AWS S3 Bucket Lifecycle Configuration Module - v1

Sets the bucket's lifecycle rules. A bucket has one lifecycle configuration, so manage it from one
place only.

*Example*
```hcl
module "example_bucket_lifecycle" {
  source = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/s3_bucket_lifecycle_configuration/v1"
  bucket = module.example_bucket.s3_bucket_bucket

  rules = [{
    id                                 = "retention"
    transitions                        = [{ days = 90, storage_class = "GLACIER_IR" }]
    expiration_days                    = 400
    noncurrent_version_expiration_days = 30
  }]
}
```

On a versioned bucket, `expiration_days` only adds a delete marker; the old version is removed by
`noncurrent_version_expiration_days`, so data lives for the sum of the two. For a versioned bucket
that never expires current objects, use `expired_object_delete_marker = true` to clean up markers
left once their old versions are gone:

```hcl
  rules = [{
    id                                 = "expire-old-versions"
    noncurrent_version_expiration_days = 30
    expired_object_delete_marker       = true
  }]
```
