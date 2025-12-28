variable "aws_region" {
  default = "ap-south-1"
}

variable "environment" {
  default = "prod"
}

variable "key_name" {
  description = "EC2 key pair name"
}

variable "ami_id" {
  description = "AMI ID"
}
