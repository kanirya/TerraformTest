variable "aws_region" {
  description = "AWS region to use for the test."
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "Optional AWS CLI profile name. Leave empty to use default credentials."
  type        = string
  default     = ""
}

variable "environment" {
  description = "Deployment environment name such as dev, qa, or prod."
  type        = string
}

variable "name_prefix" {
  description = "Prefix used for IAM resource names created by this test config."
  type        = string
  default     = "terraform-test"
}

variable "common_tags" {
  description = "Common tags applied to supported AWS resources."
  type        = map(string)
  default     = {}
}
