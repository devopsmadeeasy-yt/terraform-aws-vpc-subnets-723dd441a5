resource "aws_eip" "nat" {
  for_each = local.public_cidrs
  domain   = "vpc"
  tags = { Name = "dev-nat-${each.key}" }
}

resource "aws_nat_gateway" "dev" {
  for_each      = local.public_cidrs
  allocation_id = aws_eip.nat[each.key].id
  subnet_id     = aws_subnet.public[each.key].id
  depends_on    = [aws_internet_gateway.dev]
  tags = { Name = "dev-nat-${each.key}" }
}

resource "aws_route_table" "private" {
  for_each = local.private_cidrs
  vpc_id   = aws_vpc.dev.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.dev[each.key].id
  }
  tags = { Name = "dev-private-rt-${each.key}" }
}

resource "aws_route_table_association" "private" {
  for_each       = aws_subnet.private
  subnet_id      = each.value.id
  route_table_id = aws_route_table.private[each.key].id
}
