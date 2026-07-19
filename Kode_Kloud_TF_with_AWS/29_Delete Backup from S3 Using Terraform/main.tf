resource "null_resource" "s3_cleanup" {
  # Provisioner to download bucket contents to the host directory
  provisioner "local-exec" {
    command = "aws s3 cp s3://xfusion-bck-7003 /opt/s3-backup/ --recursive"
  }

  # Provisioner to forcefully empty and delete the S3 bucket
  provisioner "local-exec" {
    command = "aws s3 rb s3://xfusion-bck-7003 --force"
  }
}
