output "vpc_id" {
  value = aws_vpc.main.id
}

output "internet_gateway_id" {
  value = aws_internet_gateway.main.id
}

output "subnets" {
  value = { for k, v in aws_subnet.tier : k => v.id }
}

output "routes" {
  value = { for k, v in aws_route_table.tier : k => v.id }
}

output "security_groups" {
  value = local.groups
}

output "instances" {
  value = { for k, v in aws_instance.host : k => { id = v.id, private_ip = v.private_ip } }
}

output "gateway_public_ip" {
  value = aws_instance.host["gateway"].public_ip
}

output "buckets" {
  value = { for k, v in aws_s3_bucket.storage : k => v.arn }
}

output "floci_endpoint" {
  value = local.endpoint
}
