variable "aws_region" {
  type    = string
  default = "us-east-1"

  validation {
    condition     = contains(["us-east-1", "us-west-2"], var.aws_region)
    error_message = "ITAR sovereign boundary restricts deployment to us-east-1 or us-west-2."
  }
}

variable "bucket_prefix" {
  type    = string
  default = "itar-cui-vault"
}

variable "retention_days" {
  type    = number
  default = 1825
}

variable "object_lock_mode" {
  type    = string
  default = "COMPLIANCE"
}

variable "allowed_vpce_id" {
  type    = string
  default = "vpce-0123456789abcdef0"
}
