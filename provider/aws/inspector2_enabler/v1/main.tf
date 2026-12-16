data "aws_caller_identity" "current" {}

# Turning on ECR switches the registry from basic to enhanced scanning; repository scan_on_push is then ignored
resource "aws_inspector2_enabler" "main" {
  account_ids    = coalesce(var.account_ids, [data.aws_caller_identity.current.account_id])
  resource_types = var.resource_types
}
