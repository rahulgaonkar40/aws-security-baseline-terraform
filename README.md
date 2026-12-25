# AWS Security Baseline (Terraform + Checkov CI)

[![Terraform IaC Security Pipeline](https://github.com/rahulgaonkar40/aws-security-baseline-terraform/actions/workflows/iac-security.yml/badge.svg)](https://github.com/rahulgaonkar40/aws-security-baseline-terraform/actions/workflows/iac-security.yml)

Modular, CIS-aligned AWS account security baseline in Terraform, gated on every push and PR by **Terraform Format/Validate** and **Checkov**.

## Modules & Security Controls

- **modules/vpc**: Hardened VPC, restricted default SG (CKV2_AWS_12), ALL-traffic VPC Flow Logs (CKV2_AWS_11), KMS CMK encryption, 365-day log retention, IAM confused-deputy guards.
- **modules/s3_audit**: KMS-encrypted audit bucket, dedicated access-log bucket, all 4 Public Access Block flags, BucketOwnerEnforced, TLS-only policy (aws:SecureTransport = false denied), versioning, EventBridge, documented Checkov skips.
- **modules/security_services**: 14-char CIS IAM password policy (CKV_AWS_9-15), account-wide S3 public access block, default EBS encryption, GuardDuty (S3 + EBS malware), Security Hub (CIS v1.4.0 & AWS FSBP).

## CI Security Gate

Every commit runs .github/workflows/iac-security.yml:
1. terraform fmt -check -recursive
2. terraform init -backend=false && terraform validate
3. checkov -d . --framework terraform --compact

## Usage

    terraform init
    terraform plan -var="aws_region=ap-south-1" -var="project_name=prod-sec-baseline"
    terraform apply
