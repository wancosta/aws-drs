output "drs_policy_arn" {
  value = aws_iam_policy.drs_agent_policy.arn
}

output "drs_role_arn" {
  value = aws_iam_role.drs_agent_role.arn
}
