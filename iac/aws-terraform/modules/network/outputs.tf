output "hub_vpc_id" { value = aws_vpc.hub.id }
output "app_vpc_id" { value = aws_vpc.app.id }
output "app_private_subnet_cidr" { value = aws_subnet.app_private.cidr_block }
output "data_private_subnet_cidr" { value = aws_subnet.data_private.cidr_block }
output "transit_gateway_id" { value = aws_ec2_transit_gateway.this.id }
