terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

locals {
  resource_prefix = "${var.name_prefix}-${var.environment}"
  default_tags = merge(
    {
      Environment = var.environment
      ManagedBy   = "Terraform"
      Project     = var.name_prefix
    },
    var.common_tags
  )
}

provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile != "" ? var.aws_profile : null
}

# These data sources are a safe way to verify that Terraform can talk to
# your AWS account without creating infrastructure.
data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_iam_policy_document" "ec2_assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

data "aws_iam_policy_document" "readonly_test_policy" {
  statement {
    sid    = "AllowReadOnlyDiscovery"
    effect = "Allow"
    actions = [
      "ec2:Describe*",
      "s3:ListAllMyBuckets",
      "iam:ListAttachedRolePolicies"
    ]
    resources = ["*"]
  }
}

resource "aws_iam_role" "test_role" {
  name               = "${local.resource_prefix}-role-test2"
  assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json
  tags               = local.default_tags
}

resource "aws_iam_policy" "readonly_test_policy" {
  name        = "${local.resource_prefix}-readonly-policy"
  description = "Read-only policy created by the Terraform test configuration."
  policy      = data.aws_iam_policy_document.readonly_test_policy.json
  tags        = local.default_tags
}

resource "aws_iam_role_policy_attachment" "test_attachment" {
  role       = aws_iam_role.test_role.name
  policy_arn = aws_iam_policy.readonly_test_policy.arn
}
