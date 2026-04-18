terraform {
  backend "s3" {
    bucket       = "aws-project32"
    key          = "project/main/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}