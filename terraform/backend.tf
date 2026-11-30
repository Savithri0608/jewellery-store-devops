
# Terraform currently uses local state.
#
# Future production configuration:
#
# terraform {
#   backend "s3" {
#     bucket       = "your-terraform-state-bucket"
#     key          = "jewellery-store/terraform.tfstate"
#     region       = "ap-south-1"
#     encrypt      = true
#     use_lockfile = true
#   }
# }
