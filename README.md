# Terraform AWS Test Project

This repository is a cleaner Terraform starter project for validating AWS access and creating simple IAM resources across multiple environments.

It now supports environment-specific `.tfvars.json` files so you can choose `dev`, `qa`, or `prod` without editing Terraform code.

## What It Does

- Verifies Terraform can connect to an AWS account
- Reads account, region, and availability zone details
- Creates a test IAM role
- Creates a small custom read-only IAM policy
- Attaches the policy to the test role
- Applies environment-specific naming and tags

## Project Structure

- `main.tf`: Provider, data sources, IAM role, IAM policy, and attachment
- `variables.tf`: Input variables for region, profile, environment, and tags
- `outputs.tf`: Account info and created IAM resource outputs
- `environments/dev.tfvars.json`: Variables for the development environment
- `environments/qa.tfvars.json`: Variables for the QA environment
- `environments/prod.tfvars.json`: Variables for the production environment

## Environment Files

Each environment file contains values such as:

- `environment`
- `aws_region`
- `aws_profile`
- `name_prefix`
- `common_tags`

Example resource naming:

- `terraform-test-dev-role`
- `terraform-test-qa-role`
- `terraform-test-prod-role`

## Usage

Initialize Terraform once:

```powershell
terraform init
```

Preview changes for the `dev` environment:

```powershell
terraform plan -var-file="environments/dev.tfvars.json"
```

Apply the `dev` environment:

```powershell
terraform apply -auto-approve -var-file="environments/dev.tfvars.json"
```

Preview or apply the `qa` environment:

```powershell
terraform plan -var-file="environments/qa.tfvars.json"
terraform apply -auto-approve -var-file="environments/qa.tfvars.json"
```

Preview or apply the `prod` environment:

```powershell
terraform plan -var-file="environments/prod.tfvars.json"
terraform apply -auto-approve -var-file="environments/prod.tfvars.json"
```

Destroy resources for a specific environment:

```powershell
terraform destroy -auto-approve -var-file="environments/dev.tfvars.json"
```

## Customizing Environments

To add another environment, copy one of the files in `environments/` and rename it, for example:

```powershell
Copy-Item environments/dev.tfvars.json environments/staging.tfvars.json
```

Then update the values inside the new file and run:

```powershell
terraform plan -var-file="environments/staging.tfvars.json"
```

## Notes

- Terraform and AWS credentials must already be configured on the machine
- Update `aws_profile` in each `.tfvars.json` file if you use different AWS CLI profiles
- This is a solid starter structure, but remote state and environment-specific backends should be added before using it as a full production setup
