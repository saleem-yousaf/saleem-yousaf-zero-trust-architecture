resource "aws_vpc" "hub" {
  cidr_block           = var.hub_vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = { Name = "${var.environment}-hub-vpc" }
}

resource "aws_vpc" "app" {
  cidr_block           = var.app_vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = { Name = "${var.environment}-app-vpc" }
}

resource "aws_subnet" "app_private" {
  vpc_id            = aws_vpc.app.id
  cidr_block        = cidrsubnet(var.app_vpc_cidr, 8, 10)
  availability_zone = data.aws_availability_zones.available.names[0]
  tags = { Name = "${var.environment}-app-private" }
}

resource "aws_subnet" "data_private" {
  vpc_id            = aws_vpc.app.id
  cidr_block        = cidrsubnet(var.app_vpc_cidr, 8, 20)
  availability_zone = data.aws_availability_zones.available.names[1]
  tags = { Name = "${var.environment}-data-private" }
}

resource "aws_subnet" "inspection" {
  vpc_id            = aws_vpc.hub.id
  cidr_block        = cidrsubnet(var.hub_vpc_cidr, 8, 10)
  availability_zone = data.aws_availability_zones.available.names[0]
  tags = { Name = "${var.environment}-inspection" }
}

resource "aws_ec2_transit_gateway" "this" {
  description                     = "Zero Trust landing zone transit gateway"
  default_route_table_association = "disable"
  default_route_table_propagation = "disable"
  tags = { Name = "${var.environment}-tgw" }
}

data "aws_availability_zones" "available" {}
