# Creating Public Security Group
resource "aws_security_group" "Hub_VPC_Public_SG" {
  name = "public-sg"
  vpc_id = var.Hub_VPC_id

  tags = {
    Name = "Public-SG"
  }

  ingress {
    description = "Allow ssh port from anywhere"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow http port from anywhere"
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

}

resource "aws_security_group" "Hub_VPC_Private_SG" {
  name = "private-sg"
  vpc_id = var.Hub_VPC_id

  tags = {
    Name = "Private-SG"
  }

  ingress {
    description = "Allow ssh from Hub VPC public subnet only"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}