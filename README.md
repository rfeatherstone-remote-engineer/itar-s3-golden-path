[![ITAR S3 Golden Path DevSecOps](https://github.com/rfeatherstone-remote-engineer/itar-s3-golden-path/actions/workflows/devsecops-pipeline.yml/badge.svg)](https://github.com/rfeatherstone-remote-engineer/itar-s3-golden-path/actions/workflows/devsecops-pipeline.yml)

# ITAR S3 Golden Path (`itar-s3-golden-path`)

Hardened AWS S3 Terraform baseline engineered for **ITAR (22 CFR 120–130)**, **NIST SP 800-171**, and **CMMC Level 2** Controlled Unclassified Information (CUI) storage.

## Key Security Controls
* **Immutable Retention:** S3 Object Lock in `COMPLIANCE` mode (`1,825` days / 5-year audit retention) with mandatory versioning.
* **US-Person ABAC Guardrail:** Bucket policy explicitly denies any request where `aws:PrincipalTag/USPerson != "true"`.
* **VPC Endpoint Perimeter:** Restricts S3 API traffic exclusively to `aws:SourceVpce` (`vpce-0123456789abcdef0`).
* **Anti-ClickOps Protection:** `ForbidManualStateMutation` IAM policy blocks manual console/CLI changes to Object Lock, versioning, encryption, and public access settings.
* **Sovereign Encryption & Logging:** Enforces TLS-only transport (`aws:SecureTransport`), Customer Managed Key (CMK) KMS encryption with annual rotation, and dedicated server access logging.

## Offline Validation
```bash
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

## License
Released under the MIT License (`Copyright (c) 2026 rfeatherstone-remote-engineer`).
