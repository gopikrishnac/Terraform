resource "aws_s3_bucket" "s3_ran_bucket" {
  bucket = "nautilus-s3-24296"
  #acl    = "private"

  tags = {
    Name        = "nautilus-s3-24296"
  }
}
# Enable versioning for the S3 bucket
resource "aws_s3_bucket_versioning" "versioning_example" {
  bucket = aws_s3_bucket.s3_ran_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}