output "instance_public_ip" {
  value = aws_instance.sre.public_ip
}

output "instance_id" {
  value = aws_instance.sre.id
}

output "ssh_user" {
  value = "ubuntu"
}
