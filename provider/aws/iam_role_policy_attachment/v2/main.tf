# One attachment per key, so adding or removing a policy never touches the others
resource "aws_iam_role_policy_attachment" "main" {
  for_each = var.policy_arns

  role       = var.role
  policy_arn = each.value
}
