output "bastion_pulic_ip" {
  value = [aws_instance.terraform_bastion_vm.public_ip, aws_instance.terraform_bastion_vm.public_dns, aws_instance.terraform_bastion_vm.private_ip]

  # value = [aws_instance.terraform_test_vm.public_ip, aws_instance.terraform_test_vm.public_dns, aws_instance.terraform_test_vm.private_ip]
}

output "private_vm_ip" {
  value = [aws_instance.terraform_private_vm.private_ip]
}