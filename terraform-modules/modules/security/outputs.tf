output "Hub_VPC_Public_SG_id" {
  value = aws_security_group.Hub_VPC_Public_SG.id
}

output "Hub_VPC_Private_SG_id" {
  value = aws_security_group.Hub_VPC_Private_SG.id
}