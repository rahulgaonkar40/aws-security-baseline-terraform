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

output "guardduty_detector_id" {
  description = "ID of the Amazon GuardDuty detector"
  value       = module.security_services.guardduty_detector_id
}

output "securityhub_account_arn" {
  description = "ARN of the AWS Security Hub account"
  value       = module.security_services.securityhub_account_arn
}
