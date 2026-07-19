# Provision EC2 instance
resource "aws_instance" "ec2" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"
  subnet_id     = "subnet-0a46c94118745185e"
  vpc_security_group_ids = [
    "sg-cd9c9d7aa6c2bd5bc"
  ]

  tags = {
    Name = "nautilus-ec2"
  }
}

# Provision Elastic IP
resource "aws_eip" "ec2_eip" {
    instance = aws_instance.ec2.id #associating the EIP with the EC2 instance
  tags = {
    Name = "nautilus-ec2-eip"
  }
}