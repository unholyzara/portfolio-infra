output "public_ip" {
  value = aws_eip.main.public_ip
}

output "instance_id" {
  value = aws_instance.main.id
}

output "ec2_role_id" {
  value = aws_iam_role.ec2.id
}

output "instance_role_name" {
  value = aws_iam_role.ec2.name
}
