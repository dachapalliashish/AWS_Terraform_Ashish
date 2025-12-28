output "bastion_VM_ip" {
  value = [aws_instance.bastion_VM.public_ip, aws_instance.bastion_VM.private_ip]
}

output "private_VM_ip" {
  value = [aws_instance.private_VM.private_ip]
}