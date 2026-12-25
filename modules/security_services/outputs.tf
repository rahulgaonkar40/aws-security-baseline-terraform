output "guardduty_detector_id" {
  description = "ID of the enabled Amazon GuardDuty detector"
  value       = aws_guardduty_detector.this.id
}

output "securityhub_account_arn" {
  description = "ARN of the enabled AWS Security Hub account"
  value       = aws_securityhub_account.this.arn
}
