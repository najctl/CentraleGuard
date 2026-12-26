resource "aws_route_table" "tier" {
  for_each = aws_subnet.tier
  vpc_id   = aws_vpc.main.id
  tags     = { Name = "${local.prefix}-${each.key}-rt" }
}

resource "aws_route" "internet" {
  route_table_id         = aws_route_table.tier["public"].id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id
}

resource "aws_route_table_association" "tier" {
  for_each       = aws_subnet.tier
  subnet_id      = each.value.id
  route_table_id = aws_route_table.tier[each.key].id
}
