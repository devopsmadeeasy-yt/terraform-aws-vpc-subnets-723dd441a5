resource "aws_subnet" "public" {
  for_each          = local.public_cidrs
  vpc_id            = aws_vpc.dev.id
  availability_zone = each.key
  cidr_block        = each.value
  tags = { Name = "dev-public-${each.key}" }
}

resource "aws_subnet" "private" {
  for_each          = local.private_cidrs
  vpc_id            = aws_vpc.dev.id
  availability_zone = each.key
  cidr_block        = each.value
  tags = { Name = "dev-private-${each.key}" }
}
