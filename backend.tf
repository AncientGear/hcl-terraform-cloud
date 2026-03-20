# terraform {
#   required_version = ">= 1.0.0"

#   backend "s3" {
#     region  = "us-east-1"
#     bucket  = "terraform-state-backend-test-orv5tsaz-state-state"
#     key     = "terraform.tfstate"
#     profile = ""
#     encrypt = "true"

#     dynamodb_table = "terraform-state-backend-test-orv5tsaz-state-state-lock"
#   }
# }
