resource "aws_iam_role" "drs_agent_role" {
  name = var.role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action = "sts:AssumeRole"
    }]
  })

  tags = var.tags
}

resource "aws_iam_policy" "drs_agent_policy" {
  name        = var.policy_name
  description = "Policy for AWS DRS Recovery Agent"
  policy      = jsonencode(local.policy_document)
}

resource "aws_iam_role_policy_attachment" "drs_policy_attach" {
  role       = aws_iam_role.drs_agent_role.name
  policy_arn = aws_iam_policy.drs_agent_policy.arn
}

resource "aws_iam_instance_profile" "drs_instance_profile" {
  name = "drs-instance-profile"
  role = aws_iam_role.drs_agent_role.name
}