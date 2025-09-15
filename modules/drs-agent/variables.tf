variable "region" {
  description = "AWS Region"
  type        = string
}

variable "policy_name" {
  description = "Nome da IAM Policy"
  type        = string
  default     = "AWSElasticDisasterRecoveryRecoveryInstancePolicy"
}

variable "role_name" {
  description = "Nome da IAM Role"
  type        = string
  default     = "DRS-Agent-Role"
}

variable "tags" {
  description = "Tags para recursos"
  type        = map(string)
  default     = {}
}

variable "source_instance_arn" {
  description = "ARN da instância EC2 para usar na policy"
  type        = string
  default     = "*"
}
