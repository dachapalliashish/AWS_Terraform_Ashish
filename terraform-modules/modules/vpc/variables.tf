variable "Hub_VPC_cidr" {
  default = "10.0.0.0/16"
}

variable "Hub_VPC_public_subnet_cidr" {
  default = "10.0.1.0/25"
}

variable "Hub_VPC_private_subnet_cidr" {
  default = "10.0.2.0/25"
}

variable "aws_region" {
  
}