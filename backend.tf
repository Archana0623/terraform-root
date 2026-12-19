terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }


   backend "s3" {
     bucket         = "myproject-aws-s3-bucket-batch-33"
     key            = "infra/terraform.tfstate"
     region         = "us-east-1"
     dynamodb_table = "myproject-lockfile"
     encrypt        = true
     use_lockfile   = true
   }
}
