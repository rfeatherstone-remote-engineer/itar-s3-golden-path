provider "aws" {
  region                      = var.aws_region
  access_key                  = "mock"
  secret_key                  = "mock"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  default_tags {
    tags = {
      Compliance = "ITAR-CMMC-NIST800171"
      ManagedBy  = "Terraform"
    }
  }
}
