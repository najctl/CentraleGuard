locals {
  groups = {
    gateway     = aws_security_group.gateway.id
    application = aws_security_group.application.id
    data        = aws_security_group.data.id
    monitoring  = aws_security_group.monitoring.id
  }
}

resource "aws_instance" "host" {
  for_each                    = local.hosts
  ami                         = var.ami_id
  instance_type               = each.value
  subnet_id                   = aws_subnet.tier[each.key == "gateway" ? "public" : "private"].id
  associate_public_ip_address = each.key == "gateway"
  vpc_security_group_ids      = [local.groups[each.key]]
  tags = {
    Name = "${local.prefix}-${each.key}"
    Role = each.key
  }
}
