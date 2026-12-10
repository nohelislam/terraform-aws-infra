variable "aws_region" {
  description = "AWS region where resources will be provisioned"
  type        = string
  default     = "ap-southeast-1"
}

variable "project_name" {
  description = "Project prefix used for naming AWS resources"
  type        = string
  default     = "devops-health-monitor"
}

variable "vpc_cidr" {
  description = "CIDR block for the custom VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "EC2 instance type (Free Tier eligible)"
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH into the EC2 instance"
  type        = string
  default     = "0.0.0.0/0"
}

variable "discord_webhook_url" {
  description = "Discord webhook URL for server health alerts"
  type        = string
  sensitive   = true
}
