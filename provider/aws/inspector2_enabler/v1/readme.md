# AWS Inspector Enabler Module - v1

Turns Amazon Inspector on for the scan types listed, in the provider's region. With `ECR`, the
registry switches from basic to enhanced scanning: images are scanned on push and re-scanned when new
vulnerabilities are published, and repository-level `scan_on_push` is ignored.

*Example*
```hcl
module "example_inspector" {
  source         = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/inspector2_enabler/v1"
  resource_types = ["ECR"]
}
```

Removing a type from `resource_types` turns that scan type off; destroying the module turns Inspector
off for the account.
