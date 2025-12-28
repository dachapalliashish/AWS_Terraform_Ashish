variable "ami_id" {
  description = "ubuntu 24 ami in ap-aouth-1"
  
}

variable "instance_type" {
  description = "free tire"
}

variable "keypair_name" {
  description = "keypair for ec2 instances"
  type = string

}

variable "Hub_VPC_id" {
  type = string
}

variable "Hub_VPC_public_subnet_id" {
  type = string
}

variable "Hub_VPC_private_subnet_id" {
  type = string
}

variable "Hub_VPC_Public_SG_id" {
  type = string
}

variable "Hub_VPC_Private_SG_id" {
  type = string
}