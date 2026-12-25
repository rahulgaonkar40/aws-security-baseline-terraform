output "vpc_id" {
  description = "ID of the hardened baseline VPC"
  value       = aws_vpc.main.id
}

output "flow_log_group_arn" {
  description = "ARN of the KMS-encrypted CloudWatch Log Group for VPC Flow Logs"
  value       = aws_cloudwatch_log_group.vpc_flow_logs.arn
}
