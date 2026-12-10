# Terraform AWS Infrastructure & Automated Monitoring

![Terraform CI](https://github.com/nohelislam/terraform-aws-infra/actions/workflows/terraform-ci.yml/badge.svg)

Provision a custom AWS VPC and Ubuntu EC2 instance with **Terraform** that auto-bootstraps Docker and runs the [Server Health Monitor](https://github.com/nohelislam/server-health-monitor) container with Discord alerts.

## Architecture

    Terraform -> AWS (ap-southeast-1) -> VPC (10.0.0.0/16) -> Public Subnet (10.0.1.0/24)
      -> Security Group (TCP/22 in, All out) -> Ubuntu 22.04 EC2 (t3.micro)
      -> Cloud-Init (user_data) -> Docker + Health Monitor Cron (every 5m) -> Discord

## Repository Structure

- `.github/workflows/terraform-ci.yml`: GitHub Actions CI (`fmt` & `validate`)
- `providers.tf` & `variables.tf`: AWS provider config, default tags & sensitive webhook variable
- `main.tf` & `outputs.tf`: VPC, Subnet, IGW, Route Table, SG, EC2 & exported outputs
- `user_data.sh.tftpl`: Cloud-Init script to install Docker and schedule container alerts

## Usage

    aws configure
    echo 'discord_webhook_url = "[https://discord.com/api/webhooks/YOUR_ID/YOUR_TOKEN](https://discord.com/api/webhooks/YOUR_ID/YOUR_TOKEN)"' > terraform.tfvars
    terraform init && terraform apply -auto-approve
    terraform destroy -auto-approve
