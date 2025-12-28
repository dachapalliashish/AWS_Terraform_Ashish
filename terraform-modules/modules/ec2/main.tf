# Public instance in public subnet
resource "aws_instance" "bastion_VM" {
  ami = var.ami_id
  instance_type = var.instance_type
  subnet_id = var.Hub_VPC_public_subnet_id
  key_name = var.keypair_name
  vpc_security_group_ids = [var.Hub_VPC_Public_SG_id]
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y apache2
              systemctl start apache2
              systemctl enable apache2
              echo "<h1>Welcome to Terraform EC2 Bastion VM</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name = "Bastion-host"
  }
  
}

# Private instance in private subnet
resource "aws_instance" "private_VM" {
  ami = var.ami_id
  instance_type = var.instance_type
  subnet_id = var.Hub_VPC_private_subnet_id
  key_name = var.keypair_name
  vpc_security_group_ids = [var.Hub_VPC_Private_SG_id]

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y apache2
              systemctl start apache2
              systemctl enable apache2
              echo "<h1>Welcome to Terraform EC2 Private VM</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name = "Private-VM"
  }

}