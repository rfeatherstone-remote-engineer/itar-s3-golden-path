resource "aws_s3_bucket_policy" "itar_vault" {
  bucket = aws_s3_bucket.itar_vault.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "DenyInsecureTransport"
        Effect    = "Deny"
        Principal = "*"
        Action    = "s3:*"
        Resource  = [aws_s3_bucket.itar_vault.arn, "${aws_s3_bucket.itar_vault.arn}/*"]
        Condition = { Bool = { "aws:SecureTransport" = "false" } }
      },
      {
        Sid       = "DenyNonUSPersonABAC"
        Effect    = "Deny"
        Principal = "*"
        Action    = "s3:*"
        Resource  = [aws_s3_bucket.itar_vault.arn, "${aws_s3_bucket.itar_vault.arn}/*"]
        Condition = { StringNotEquals = { "aws:PrincipalTag/USPerson" = "true" } }
      }
    ]
  })
}

resource "aws_iam_policy" "forbid_manual_state_mutation" {
  name        = "ForbidManualStateMutation"
  description = "Anti-ClickOps guardrail blocking manual mutation of ITAR S3 controls"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "ForbidManualStateMutation"
        Effect = "Deny"
        Action = [
          "s3:PutObjectLockConfiguration",
          "s3:PutObjectRetention",
          "s3:PutBucketVersioning",
          "s3:PutBucketPolicy",
          "s3:PutBucketPublicAccessBlock",
          "s3:PutEncryptionConfiguration"
        ]
        Resource = aws_s3_bucket.itar_vault.arn
        Condition = {
          StringNotLike = {
            "aws:PrincipalArn" = "arn:aws:iam::123456789012:role/TerraformCI*"
          }
        }
      }
    ]
  })
}

resource "aws_iam_policy" "enforce_vpce_boundary" {
  name = "EnforceITARVPCEndpointBoundary"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "DenyNonVPCEndpoint"
      Effect    = "Deny"
      Action    = "s3:*"
      Resource  = [aws_s3_bucket.itar_vault.arn, "${aws_s3_bucket.itar_vault.arn}/*"]
      Condition = { StringNotEquals = { "aws:SourceVpce" = var.allowed_vpce_id } }
    }]
  })
}
