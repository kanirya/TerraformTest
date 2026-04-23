output "aws_account_id" {
  description = "AWS account ID used by the current credentials."
  value       = data.aws_caller_identity.current.account_id
}

output "aws_user_arn" {
  description = "ARN of the IAM user or role Terraform is using."
  value       = data.aws_caller_identity.current.arn
}

output "aws_region" {
  description = "Resolved AWS region."
  value       = data.aws_region.current.name
}

output "availability_zones" {
  description = "Available AZs in the selected region."
  value       = data.aws_availability_zones.available.names
}

output "iam_role_name" {
  description = "Name of the IAM role created by this test config."
  value       = aws_iam_role.test_role.name
}

output "iam_role_arn" {
  description = "ARN of the IAM role created by this test config."
  value       = aws_iam_role.test_role.arn
}

output "iam_policy_arn" {
  description = "ARN of the custom IAM policy attached to the test role."
  value       = aws_iam_policy.readonly_test_policy.arn
}
