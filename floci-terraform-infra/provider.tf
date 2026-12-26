provider "aws" {
  region                      = var.aws_region
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  skip_region_validation      = true
  s3_use_path_style           = true
  endpoints {
    ec2 = local.endpoint
    s3  = local.endpoint
    sts = local.endpoint
    iam = local.endpoint
  }
  default_tags {
    tags = {
      Project     = "CentraleGuard"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}
