locals {
  public_cidrs = {
    "us-west-2a" = "10.0.0.0/24"
    "us-west-2b" = "10.0.1.0/24"
    "us-west-2c" = "10.0.2.0/24"
  }
}

locals {
  private_cidrs = {
    "us-west-2a" = "10.0.3.0/24"
    "us-west-2b" = "10.0.4.0/24"
    "us-west-2c" = "10.0.5.0/24"
  }
}

resource "aws_vpc" "dev" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = { Name = "dev-vpc" }
}
