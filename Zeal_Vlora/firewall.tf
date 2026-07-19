resource "aws_security_group" "firewall" {
  name        = "firewall-sg"
  description = "Security group for firewall"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "firewall-sg"
  }
}

resource "aws_security_group_rule" "allow_http" {
  security_group_id = aws_security_group.firewall.id
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.firewall.id
}

resource "aws_security_group_rule" "allow_https" {
  source_security_group_id = aws_security_group.firewall.id 
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.firewall.id
}

resource "aws_security_group_rule" "allow_outbound" {
  source_security_group_id = aws_security_group.firewall.id
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.firewall.id
}
