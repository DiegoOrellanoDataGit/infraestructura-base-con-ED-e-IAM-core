# VPC = Virtual Private Cloud

resource "aws_vpc" "data_vpc" {
    cidr_block = var.vpc_cidr
    enable_dns_hostnames = true
    enable_dns_support = true

    tags = {
      Name = "vpc-data-${var.environment}"
      Environment = var.environment
      ManagedBy = "Terraform"

    }
  
}

# Subredes

resource "aws_subnet" "private_subnet" {
  count = length(var.private_subnet_cidrs)
  vpc_id = aws_vpc.data_vpc.id
  cidr_block = var.private_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]

tags = {
  Name = "rt-private-${var.environment}"
  Environment = var.environment
  ManagedBy = "Terraform"
}
}
resource "aws_route_table_association" "private_assoc" {
  count          = length(aws_subnet.private_subnet)
  subnet_id      = aws_subnet.private_subnet[count.index].id
  route_table_id = aws_route_table.private_rt.id
}


# S3 GETWAY VPC ENDPOINT

resource "aws_vpc_endpoint" "s3_endpoint" {
  vpc_id = aws_vpc.data_vpc.id
  service_name = "com.amazonaws.us-east-1.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids = [aws_route_table.private_rt.id]

  tags = {
    Name = "vpce-s3-gateway-${var.environment}"
    Environment = var.environment
    ManagedBy = "Terraform"
  }
}

resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.data_vpc.id

  tags = {
    Name = "private-route-table"
  }
}
