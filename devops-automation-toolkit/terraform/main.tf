terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "environment_artifacts" {
  bucket = var.artifact_bucket_name

  tags = {
    Environment = var.environment
    ManagedBy   = "devops-automation-toolkit"
  }
}

resource "aws_sqs_queue" "deployment_events" {
  name                      = "${var.environment}-deployment-events"
  message_retention_seconds = 1209600

  tags = {
    Environment = var.environment
    ManagedBy   = "devops-automation-toolkit"
  }
}
