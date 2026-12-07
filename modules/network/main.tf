variable "name" {
  type        = string
  description = "Membre 2"
}
variable "vpc_id" {
  type = string

}

variable "subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"

}
resource "aws_subnet" "G1" {
  vpc_id     = var.vpc_id
  cidr_block = var.subnet_cidr
  availability_zone = "us-east-1a"

  tags = {
    Name = "${var.name}-subnet"
  }
}
resource "aws_internet_gateway" "G1" {
  vpc_id = var.vpc_id

  tags = {
    Name = "${var.name}-igw"
  }
}
resource "aws_route_table" "G1" {
  vpc_id = var.vpc_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.G1.id
  }

  tags = {
    Name = "${var.name}-route-table"
  }
}
resource "aws_route_table_association" "G1" {
  subnet_id      = aws_subnet.G1.id
  route_table_id = aws_route_table.G1.id
}
output "subnet_id" {
  value = aws_subnet.G1.id
}
