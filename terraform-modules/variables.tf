variable "aws_region" {
    type = string
    default = "ap-south-1"
}

variable "keypair_name" {
  description = "Keypair for EC2 instances"
}

variable "ami_id" {
  description = "ami id for ubuntu 22 in ap-south-1 region"
}

variable "instance_type" {
    description = "free tire"
    type = string
    default = "t3.micro"
  
}

# variable "Hub_VPC_id" {
  
# }

# variable "Hub_VPC_public_subnet_id" {
  
# }

# variable "Hub_VPC_private_subnet_id" {
  
# }