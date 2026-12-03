# ---- Part 1 foundation: VPC + public subnet + internet gateway ----
resource "aws_vpc" "nextwork" {
  cidr_block           = "10.0.0.0/16"   # 65,536 private IPs for everything we build
  enable_dns_hostnames = true
  tags                 = { Name = "NextWork VPC" }
}

data "aws_availability_zones" "available" {}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.nextwork.id
  cidr_block              = "10.0.0.0/24"  # 256 IPs
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true            # what makes it "public" in practice (plus the IGW route)
  tags                    = { Name = "NextWork Public Subnet" }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.nextwork.id
  tags   = { Name = "NextWork IG" }
}

output "vpc_id" { value = aws_vpc.nextwork.id }
output "public_subnet_id" { value = aws_subnet.public.id }
output "igw_id" { value = aws_internet_gateway.igw.id }
