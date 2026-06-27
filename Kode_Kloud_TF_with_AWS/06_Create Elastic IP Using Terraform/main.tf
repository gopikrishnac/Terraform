# Allocates the Elastic IP by itself
resource "aws_eip" "devops-eip" {
  domain = "vpc"

  tags = {
    Name = "devops-eip"
  }
}
