# AWS VPC Flow Log Module - v1

Captures IP traffic for one VPC and delivers the records to an S3 bucket.

*Example*
```hcl
module "example_vpc_flow_log" {
  source          = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/vpc_flow_log/v1"
  depends_on      = [module.example_flow_logs_bucket_policy]
  vpc_id          = module.example_vpc.vpc_id
  traffic_type    = "REJECT"
  log_destination = module.example_flow_logs_bucket.s3_bucket_arn

  tags = {
    Name : "example-vpc-flow-log",
  }
}
```

The bucket policy needs `s3:GetBucketAcl` on the bucket and `s3:PutObject` on
`AWSLogs/<account id>/*` for `delivery.logs.amazonaws.com`, conditioned on `aws:SourceAccount` and
`aws:SourceArn` (`arn:aws:logs:<region>:<account id>:*`). If the bucket uses SSE-KMS, the key policy
must let `delivery.logs.amazonaws.com` call `kms:GenerateDataKey*` and `kms:Decrypt`.

`traffic_type` defaults to `REJECT`, the cheapest useful start; `ALL` also records accepted flows.
