variable "name" {
  type = string
}

variable "vpc_id" {
  type = string
}

resource "aws_security_group" "test-sg" {
  name        = "EC2-Security-Group-${var.name}"
  description = "Allow HTTP and SSH traffic"
  vpc_id      = var.vpc_id

  tags = {
    Name = "EC2-Security-Group-${var.name}"
  }
}

resource "aws_vpc_security_group_ingress_rule" "test-http" {
  security_group_id = aws_security_group.test-sg.id

  description = "Allow HTTP"
  ip_protocol = "tcp"
  from_port   = 80
  to_port     = 80
  cidr_ipv4   = "0.0.0.0/0"
}

resource "aws_vpc_security_group_ingress_rule" "test-ssh" {
  security_group_id = aws_security_group.test-sg.id

  description = "Allow SSH"
  ip_protocol = "tcp" # "ssh" n'est pas une valeur valide
  from_port   = 22
  to_port     = 22
  cidr_ipv4   = "0.0.0.0/0"
}

resource "aws_vpc_security_group_egress_rule" "test-all-out" {
  security_group_id = aws_security_group.test-sg.id

  description = "Allow all outbound"
  ip_protocol = "-1"
  cidr_ipv4   = "0.0.0.0/0"
}

output "sg_id" {
  value = aws_security_group.test-sg.id
}
