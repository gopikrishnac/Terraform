# Provision EC2 instance
resource "aws_instance" "ec2" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.nano" #modified from t2.micro to t2.nano
  subnet_id     = ""
  vpc_security_group_ids = [
    "sg-d503a28d68f5b6ed8"
  ]

  tags = {
    Name = "devops-ec2"
  }
}