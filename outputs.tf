output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the created public subnet"
  value       = aws_subnet.public.id
}

output "ec2_instance_id" {
  description = "ID of the EC2 monitoring instance"
  value       = aws_instance.monitor_node.id
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 monitoring instance"
  value       = aws_instance.monitor_node.public_ip
}

output "ssh_command" {
  description = "Command to SSH into the EC2 instance"
  value       = "ssh -i ~/.ssh/terraform-aws-key ubuntu@${aws_instance.monitor_node.public_ip}"
}
