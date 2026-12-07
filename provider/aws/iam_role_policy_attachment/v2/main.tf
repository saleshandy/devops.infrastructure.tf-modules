# One attachment per map entry, keyed by a stable name. Adding or removing a policy only
# touches that entry. v1 used count, so removing a policy from the middle of the list
# shifted the indexes and detached/re-attached every policy after it.
resource "aws_iam_role_policy_attachment" "main" {
  for_each = var.policy_arns

  role       = var.role
  policy_arn = each.value
}
