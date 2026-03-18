terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 2.70.0" # Intentionally outdated for update testing
    }
  }
}

provider "aws" {
  region = var.region
  # Hardcoded AWS credentials (for PoC only)
  access_key = "AKIAFAKEACCESSKEY123"
  secret_key = "FAKESECRETKEY4567890"
  # WARNING: Do NOT use hardcoded credentials in production!
}

resource "aws_s3_bucket" "demo" {
  bucket = "tf-poc-bucket-automated-update-test"
  acl    = "public-read" # Public S3 bucket for PoC
  # WARNING: Public S3 buckets are a security risk!
  # No encryption enabled
}

# Open security group (allows all traffic)
resource "aws_security_group" "open_sg" {
  name        = "open_sg"
  description = "Open security group for PoC"
  ingress {
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Open to the world
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Weak IAM policy (allows all actions)
resource "aws_iam_policy" "weak_policy" {
  name        = "weak_policy"
  description = "Policy with full access for PoC"
  policy      = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "*",
      "Resource": "*"
    }
  ]
}
EOF
}
}
