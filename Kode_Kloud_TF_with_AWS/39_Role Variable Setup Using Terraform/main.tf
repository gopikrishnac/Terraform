resource "aws_iam_role" "example" {
  name                = var.KKE_iamrole
  assume_role_policy  = jsonencode({
    Version = "2012-10-17"
    Statement = [
    ]
  })
}