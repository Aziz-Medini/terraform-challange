variable "name" {
  type        = string
  description = "Membre 1"
}

variable "cidr" {
  type    = string
  default = "10.0.0.0/16"
}

resource "aws_vpc" "G1" {
  cidr_block           = var.cidr
  enable_dns_hostnames = true

  tags = {
    Name = "${var.name}-vpc"
  }
}

output "vpc_id" {
  value = aws_vpc.G1.id
}
