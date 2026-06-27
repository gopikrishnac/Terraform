resource "tls_private_key" "nautilus-kp" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "aws_key_pair" "nautilus-kp" {
  key_name   = "nautilus-kp"
  public_key = tls_private_key.nautilus-kp.public_key_openssh
}

resource "local_file" "private_key" {
  filename        = "/home/bob/nautilus-kp.pem"
  content         = tls_private_key.nautilus-kp.private_key_pem
  file_permission = "0400"
}


resource "aws_instance" "nautilus-ec2" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"
  key_name      = aws_key_pair.nautilus-kp.key_name

  tags = {
    Name = "nautilus-ec2"
  }
}