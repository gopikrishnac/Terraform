resource "aws_s3_bucket" "my_bucket" {
  bucket = "datacenter-cp-2476"
  acl    = "private"

  tags = {
    Name        = "datacenter-cp-2476"
  }
}

resource "null_resource" "s3_cleanup" {
  # Provisioner to download bucket contents to the host directory
  provisioner "local-exec" {
    command = "aws s3 cp /tmp/datacenter.txt s3://datacenter-cp-2476 --recursive"
  }
}