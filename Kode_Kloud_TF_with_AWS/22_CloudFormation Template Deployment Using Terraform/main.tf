resource "aws_cloudformation_stack" "nautilus-stack" {
  name = "nautilus-stack"
  template_body = jsonencode(
  {
    "AWSTemplateFormatVersion": "2010-09-09",
    "Resources": {
      "MyS3Bucket": {
        "Type": "AWS::S3::Bucket",
        "Properties": {
          "BucketName": "nautilus-bucket-5635",
          "VersioningConfiguration": {
            "Status": "Enabled"
          }
        }
      }
    }
  })
}