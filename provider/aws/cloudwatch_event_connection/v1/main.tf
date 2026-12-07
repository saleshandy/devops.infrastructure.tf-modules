# EventBridge keeps the auth values in a Secrets Manager secret it manages
resource "aws_cloudwatch_event_connection" "main" {
  name               = var.name
  description        = var.description
  authorization_type = var.authorization_type
  kms_key_identifier = var.kms_key_identifier

  auth_parameters {
    dynamic "api_key" {
      for_each = var.authorization_type == "API_KEY" ? [1] : []
      content {
        key   = var.api_key_name
        value = var.api_key_value
      }
    }

    dynamic "basic" {
      for_each = var.authorization_type == "BASIC" ? [1] : []
      content {
        username = var.basic_username
        password = var.basic_password
      }
    }
  }
}
