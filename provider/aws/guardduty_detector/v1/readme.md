# AWS GuardDuty Detector Module - v1

Turns GuardDuty on in the provider's region and sets its protection plans. Route findings with the
`cloudwatch_event_rule` and `cloudwatch_event_target` modules; suppress noise with `guardduty_filter`.

*Example*
```hcl
module "example_guardduty_detector" {
  source = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/guardduty_detector/v1"

  features = {
    EKS_AUDIT_LOGS = {}
    RUNTIME_MONITORING = {
      additional_configuration = {
        EKS_ADDON_MANAGEMENT         = "ENABLED"
        ECS_FARGATE_AGENT_MANAGEMENT = "DISABLED"
        EC2_AGENT_MANAGEMENT         = "DISABLED"
      }
    }
    S3_DATA_EVENTS = {}
  }

  tags = {
    Name : "example-guardduty",
    Author : "Terraform",
  }
}
```

A region that already has a detector (even a suspended one) must be imported, not created:
`terraform import 'module.example_guardduty_detector.aws_guardduty_detector.main' <detector-id>`.
