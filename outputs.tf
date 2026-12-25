output "vpc_id" {
  description = "ID of the hardened baseline VPC"
  value       = module.vpc.vpc_id
}

output "flow_log_group_arn" {
  description = "ARN of the VPC Flow Logs CloudWatch Log Group"
  value       = module.vpc.flow_log_group_arn
}

output "audit_bucket_arn" {
  description = "ARN of the KMS-encrypted S3 audit bucket"
  value       = module.s3_audit.audit_bucket_arn
}
