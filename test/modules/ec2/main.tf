resource "aws_instance" "bastion" {
  ami                         = var.ami_id
  instance_type               = "t2.micro"
  subnet_id                   = var.public_subnet_id
  vpc_security_group_ids      = [var.public_sg_id]
  key_name                    = var.key_name
  associate_public_ip_address = true

  tags = {
    Name = "bastion-host"
  }
}

resource "aws_instance" "private" {
  ami                    = var.ami_id
  instance_type           = "t3.micro"
  subnet_id               = var.private_subnet_id
  vpc_security_group_ids  = [var.private_sg_id]
  key_name                = var.key_name

  tags = {
    Name = "private-instance"
  }
}
