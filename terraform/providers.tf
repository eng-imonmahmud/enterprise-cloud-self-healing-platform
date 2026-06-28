terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = {
      Project     = "Automated Cloud Observability and Self-Healing Incident Response System"
      Environment = "Production"
      ManagedBy   = "Terraform"
    }
  }
}
