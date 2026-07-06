variable "role_name" {
  description = "IAM role name."
  type        = string
}

variable "artifact_bucket" {
  description = "Artifact bucket ARN."
  type        = string
}

variable "ecr_repository" {
  description = "ECR repository ARN."
  type        = string
}

variable "tags" {
  description = "Tags applied to resources."
  type        = map(string)
  default     = {}
}
