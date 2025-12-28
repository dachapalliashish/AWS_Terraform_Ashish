resource "aws_security_group" "terraform_public_sg" {
  vpc_id = aws_vpc.terraform_vpc.id
  name = "terraform_public_sg"
  description = "Allow ssh and http traffic"

  ingress {
    description = "ssh"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "http"
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Outbound rules"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks =  ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "terraform_private_sg" {
  vpc_id = aws_vpc.terraform_vpc.id
  name = "terraform_private_sg"
  description = "Allow ssh and http traffic"

  ingress {
    description = "ssh"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "outbound rules"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "terraform_bastion_vm" {
  ami = var.ami_id
  instance_type = var.instance_type
  subnet_id = aws_subnet.public_subnet.id
  key_name = var.key_name

  vpc_security_group_ids = [aws_security_group.terraform_public_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y apache2
              systemctl start apache2
              systemctl enable apache2
              echo "<h1>Welcome to Terraform EC2 Public VM</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name = "terraform-apache-server"
  }
}

resource "aws_instance" "terraform_private_vm" {
  ami = var.ami_id
  instance_type = var.instance_type
  subnet_id = aws_subnet.private_subnet.id
  key_name = var.key_name

  vpc_security_group_ids = [aws_security_group.terraform_private_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y apache2
              systemctl start apache2
              systemctl enable apache2
              echo "<h1>Welcome to Terraform EC2 Private VM</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name = "terraform-private -server"
  }
}

resource "aws_instance" "test" {
  ami = var.ami_id
  instance_type = var.instance_type
  subnet_id = aws_subnet.private_subnet.id
  key_name = var.key_name

  vpc_security_group_ids = [aws_security_group.terraform_public_sg.id]
  
  tags = {
    Name = "test"
  }

}