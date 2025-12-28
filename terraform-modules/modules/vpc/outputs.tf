output "Hub_VPC_id" {
  value = aws_vpc.Hub_VPC.id
}

output "Hub_VPC_public_subnet_id" {
  value = aws_subnet.Hub_VPC_public_subnet.id
}

output "Hub_VPC_private_subnet_id" {
  value = aws_subnet.Hub_VPC_private_subnet.id
}

output "Hub_VPC_cidr" {
  value = aws_vpc.Hub_VPC.cidr_block
}

output "Hub_VPC_public_subnet_cidr" {
  value = aws_subnet.Hub_VPC_public_subnet.cidr_block
}