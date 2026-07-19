resource "aws_vpc" "datacenter-vpc" {
  cidr_block = var.cidr_block
    tags = {
        Name = var.KKE_vpc
    }
}