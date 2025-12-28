variable "aws_region" {
  default = "ap-south-1"
}

variable "vpc_cidr" {
  default = "10.0.0.0/24"
}

variable "public_subnet_cidr" {
  default = "10.0.0.0/25"
}

variable "private_subnet_cidr" {
  default = "10.0.0.128/25"
}

variable "instance_type" {
  description = "instance type t3.micro"
  type = string
  default = "t3.micro"
}

variable "key_name" {
  description = "Ec2 key pair name"
}

variable "ami_id" {
  description = "ami id for EC2 instance"
}