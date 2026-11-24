output "itar_vault_arn" {
  value = aws_s3_bucket.itar_vault.arn
}

output "kms_key_arn" {
  value = aws_kms_key.itar_cmk.arn
}
