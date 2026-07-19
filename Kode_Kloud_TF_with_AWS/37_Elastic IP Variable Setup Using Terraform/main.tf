# Provision Elastic IP
resource "aws_eip" "ec2_eip" {
  tags = {
    Name = var.KKE_eip
  }
}