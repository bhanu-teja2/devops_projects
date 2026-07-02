variable "aws_region" {
  description = "AWS region used for the example resources."
  type        = string
  default     = "eu-central-1"
}

variable "environment" {
  description = "Environment name."
  type        = string
  default     = "dev"
}

variable "artifact_bucket_name" {
  description = "Globally unique S3 bucket name for environment artifacts."
  type        = string
}
