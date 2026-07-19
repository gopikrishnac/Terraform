resource "aws_iam_user" "example" {
  name          = "iamuser_jim"
  path          = "/"
  force_destroy = true
}
