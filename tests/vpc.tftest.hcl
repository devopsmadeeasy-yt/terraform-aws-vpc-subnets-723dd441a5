mock_provider "aws" {}

run "three_az_vpc" {
  command = plan

  assert {
    condition = (
      aws_vpc.dev.cidr_block == "10.0.0.0/16" &&
      aws_vpc.dev.enable_dns_support &&
      aws_vpc.dev.enable_dns_hostnames &&
      length(aws_subnet.public) == 3 &&
      length(aws_subnet.private) == 3 &&
      length(aws_eip.nat) == 3 &&
      length(aws_nat_gateway.dev) == 3 &&
      length(aws_route_table.private) == 3 &&
      length(aws_route_table_association.public) == 3 &&
      length(aws_route_table_association.private) == 3
    )
    error_message = "Expected one VPC, six subnets and three zonal NAT paths."
  }

  assert {
    condition = alltrue([
      for az, cidr in local.public_cidrs :
      aws_subnet.public[az].availability_zone == az &&
      aws_subnet.private[az].availability_zone == az &&
      aws_subnet.public[az].cidr_block == cidr &&
      aws_subnet.private[az].cidr_block == local.private_cidrs[az] &&
      aws_eip.nat[az].domain == "vpc"
    ])
    error_message = "Mismatched AZ, subnet CIDR or EIP domain."
  }
}
