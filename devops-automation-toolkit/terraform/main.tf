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

locals {
  common_tags = {
    Environment = var.environment
    ManagedBy   = "devops-automation-toolkit"
    Project     = var.project_name
  }
}

resource "aws_s3_bucket" "environment_artifacts" {
  bucket = var.artifact_bucket_name

  tags = local.common_tags
}

resource "aws_sqs_queue" "deployment_events" {
  name                      = "${var.environment}-deployment-events"
  message_retention_seconds = 1209600

  tags = local.common_tags
}

module "payment_api_ecr" {
  source = "./modules/ecr"

  repository_name = "${var.environment}/payment-api"
  tags            = local.common_tags
}

module "jenkins_deployer" {
  source = "./modules/iam_deployer"

  role_name       = "${var.environment}-jenkins-deployer"
  artifact_bucket = aws_s3_bucket.environment_artifacts.arn
  ecr_repository  = module.payment_api_ecr.repository_arn
  tags            = local.common_tags
}
