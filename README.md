# Terraform AWS Test Project

This repository is a personal Terraform test project for trying AWS account access and simple IAM resources.

It is intended for learning and validation only.

## What It Does

- Verifies Terraform can connect to an AWS account
- Reads account, region, and availability zone details
- Creates a test IAM role
- Creates a small custom read-only IAM policy
- Attaches the policy to the test role

## Files

- `main.tf`: Provider, data sources, IAM role, IAM policy, and attachment
- `variables.tf`: Region, AWS profile, and naming variables
- `outputs.tf`: Account info and created IAM resource outputs

## Usage

Initialize Terraform:

```powershell
terraform init
```

Preview the changes:

```powershell
terraform plan -var="name_prefix=mytest" -var="aws_region=us-east-1"
```

Apply the configuration:

```powershell
terraform apply -auto-approve -var="name_prefix=mytest" -var="aws_region=us-east-1"
```

If you use an AWS CLI profile:

```powershell
terraform apply -auto-approve -var="aws_profile=default" -var="name_prefix=mytest"
```

Destroy the test resources when finished:

```powershell
terraform destroy -auto-approve -var="name_prefix=mytest"
```

## Notes

- This project is for testing a personal AWS setup
- It should not be used as-is for production
- Terraform and AWS credentials must already be configured on the machine
