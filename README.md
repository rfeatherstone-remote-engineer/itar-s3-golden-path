[![ITAR S3 Golden Path CI](https://github.com/rfeatherstone-remote-engineer/itar-s3-golden-path/actions/workflows/devsecops-pipeline.yml/badge.svg)](https://github.com/rfeatherstone-remote-engineer/itar-s3-golden-path/actions/workflows/devsecops-pipeline.yml)

# ITAR / CMMC Level 2 Compliant S3 Storage Module ("Golden Path")

Production-hardened Terraform baseline enforcing **ITAR (22 CFR 120–130)**, **NIST SP 800-171**, and **CMMC Level 2** guardrails for Controlled Unclassified Information (CUI).

## Compliance Control Matrix

| Control Domain | Regulatory Citation | Enforced Terraform Guardrail |
| :--- | :--- | :--- |
| **Encryption at Rest** | NIST 800-171 3.13.11 | Dedicated CMK KMS (`enable_key_rotation = true`) + Bucket Keys |
| **WORM Immutability** | ITAR / CMMC AU.L2-3.3.8 | S3 Object Lock (`COMPLIANCE` mode, `1,825` days / 5 years) |
| **Sovereign ABAC & VPC** | 22 CFR 120.50 / AC.L2-3.1.3 | Deny `USPerson != "true"` + Deny non-VPC Endpoint (`aws:SourceVpce`) |
| **Anti-ClickOps** | CM.L2-3.4.2 / SOX 404 | `ForbidManualStateMutation` IAM policy + offline CI gates |

## Architecture Overview

```text
+-------------------------------------------------------------------+

| Authorized Terraform CI Role (Anti-ClickOps + USPerson=true ABAC) |
+---------------------------------+---------------------------------+
                                  | TLS 1.2+ & VPC Endpoint Only
                                  v
+-------------------------------------------------------------------+

| Primary ITAR/CUI Vault (aws_s3_bucket.itar_vault)                 |
|  * CMK KMS Encryption + Annual Rotation + S3 Bucket Key           |
|  * S3 Object Lock (COMPLIANCE Mode, 1,825 Days / 5 Years)         |
|  * 100% Public Access Block + Versioning Enabled                  |
+---------------------------------+---------------------------------+
                                  | Server Access Logs
                                  v
+-------------------------------------------------------------------+

| Centralized Audit Log Bucket (aws_s3_bucket.access_logs)          |
|  * AES256 Server-Side Encryption + Versioning + Public Block      |
+-------------------------------------------------------------------+
```

## License
Released under the MIT License (`Copyright (c) 2026 rfeatherstone-remote-engineer`).
