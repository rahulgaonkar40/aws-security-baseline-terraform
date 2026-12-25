output "audit_bucket_name" {
  description = "Name of the hardened S3 audit log bucket"
  value       = aws_s3_bucket.audit.id
}

output "audit_bucket_arn" {
  description = "ARN of the hardened S3 audit log bucket"
  value       = aws_s3_bucket.audit.arn
}

output "kms_key_arn" {
  description = "ARN of the KMS CMK encrypting the audit log bucket"
  value       = aws_kms_key.s3_audit.arn
}
