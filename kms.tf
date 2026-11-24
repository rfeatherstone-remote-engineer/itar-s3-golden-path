resource "aws_kms_key" "itar_cmk" {
  description             = "CMK for ITAR/CUI S3 Object Lock Vault"
  deletion_window_in_days = 30
  enable_key_rotation     = true

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "EnableRootKeyAdmin"
        Effect    = "Allow"
        Principal = { AWS = "arn:aws:iam::123456789012:root" }
        Action    = "kms:*"
        Resource  = "*"
      }
    ]
  })
}

resource "aws_kms_alias" "itar_cmk" {
  name          = "alias/${var.bucket_prefix}"
  target_key_id = aws_kms_key.itar_cmk.key_id
}
