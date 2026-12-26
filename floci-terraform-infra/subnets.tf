resource "aws_subnet" "tier" {
  for_each = {
    public  = var.public_subnet_cidr
    private = var.private_subnet_cidr
  }
  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = each.key == "public"
  tags                    = { Name = "${local.prefix}-${each.key}" }
}
