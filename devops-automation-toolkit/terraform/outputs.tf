output "artifact_bucket_name" {
  description = "S3 bucket used for deployment and readiness artifacts."
  value       = aws_s3_bucket.environment_artifacts.bucket
}

output "deployment_events_queue_url" {
  description = "SQS queue URL for deployment events."
  value       = aws_sqs_queue.deployment_events.url
}

output "payment_api_repository_url" {
  description = "ECR repository URL for the payment API image."
  value       = module.payment_api_ecr.repository_url
}

output "jenkins_deployer_role_arn" {
  description = "IAM role ARN used by the CI/CD deployer."
  value       = module.jenkins_deployer.role_arn
}
