terraform {
  source = "../../modules/drs-agent"
}

inputs = {
  region     = "us-east-2"
  role_name  = "DRS-Agent-Role-Dev"
  source_instance_arn  = "arn:aws:ec2:us-east-2:167871570924:instance/*"
  tags = {
    Environment = "Dev"
    Project     = "AWS-DRS"
  }
}
