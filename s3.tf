resource "aws_s3_bucket" "itar_vault" {
  bucket              = "${var.bucket_prefix}-123456789012"
  object_lock_enabled = true
}

resource "aws_s3_bucket_versioning" "itar_vault" {
  bucket = aws_s3_bucket.itar_vault.id
  versioning_configuration {
    status = "Enabled"
    filter {}
  }
}

resource "aws_s3_bucket_object_lock_configuration" "itar_vault" {
  bucket = aws_s3_bucket.itar_vault.id
  rule {
    default_retention {
      mode = var.object_lock_mode
      days = var.retention_days
    }
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "itar_vault" {
  bucket = aws_s3_bucket.itar_vault.id
  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = aws_kms_key.itar_cmk.arn
      sse_algorithm     = "aws:kms"
    }
    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket_public_access_block" "itar_vault" {
  bucket                  = aws_s3_bucket.itar_vault.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_lifecycle_configuration" "itar_vault" {
  bucket = aws_s3_bucket.itar_vault.id
  rule {
    id     = "itar-archive-and-abort"
    status = "Enabled"
    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }
    transition {
      days          = 365
      storage_class = "GLACIER_IR"
    }
  }
}

resource "aws_s3_bucket" "access_logs" {
  bucket = "${var.bucket_prefix}-logs-123456789012"
}

resource "aws_s3_bucket_logging" "itar_vault" {
  bucket        = aws_s3_bucket.itar_vault.id
  target_bucket = aws_s3_bucket.access_logs.id
  target_prefix = "itar-vault-logs/"
}

resource "aws_s3_bucket_versioning" "access_logs" {
  bucket = aws_s3_bucket.access_logs.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "access_logs" {
  bucket = aws_s3_bucket.access_logs.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "access_logs" {
  bucket                  = aws_s3_bucket.access_logs.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
