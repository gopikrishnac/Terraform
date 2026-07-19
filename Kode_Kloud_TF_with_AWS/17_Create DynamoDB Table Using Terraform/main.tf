resource "aws_dynamodb_table" "nautilus_users" {
  name           = "nautilus-users"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "nautilus_id"

  attribute {
    name = "nautilus_id"
    type = "S"
  }
}
