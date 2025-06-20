#VPC
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    Name = "${local.name}-vpc"
  }
}
resource "aws_default_security_group" "default" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "${local.name}-default-security-group-DO-NOT-USE"
  }
}
#SUBNETS and ROUTE TABLES
# Public Subnets
resource "aws_subnet" "public" {
  count                   = length(var.public_subnets)
  vpc_id                  = aws_vpc.main.id
  map_public_ip_on_launch = true
  cidr_block              = var.public_subnets[count.index].cidr_block
  availability_zone       = var.public_subnets[count.index].availability_zone

  tags = merge({
    Name = "${local.name}-public-subnet-${count.index + 1}"
  }, try(var.public_subnets[count.index].additional_tags, {}))
}

resource "aws_route_table_association" "public" {
  count          = length(var.public_subnets)
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

# Private Subnets
resource "aws_subnet" "private" {
  count             = length(var.private_subnets)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnets[count.index].cidr_block
  availability_zone = var.private_subnets[count.index].availability_zone

  tags = merge({
    Name = "${local.name}-private-subnet-${count.index + 1}"
  }, try(var.private_subnets[count.index].additional_tags, {}))
}

resource "aws_route_table_association" "nat" {
  count          = length(var.private_subnets)
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.nat.id
}

# Internal Subnets
resource "aws_subnet" "internal" {
  count             = length(var.internal_subnets)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.internal_subnets[count.index].cidr_block
  availability_zone = var.internal_subnets[count.index].availability_zone

  tags = merge({
    Name = "${local.name}-internal-subnet-${count.index + 1}"
  }, try(var.internal_subnets[count.index].additional_tags, {}))
}

resource "aws_route_table_association" "internal" {
  count          = length(var.internal_subnets)
  subnet_id      = aws_subnet.internal[count.index].id
  route_table_id = aws_route_table.internal.id
}
