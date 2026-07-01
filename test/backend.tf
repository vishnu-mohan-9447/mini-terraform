terraform {
  backend "s3" {
    bucket       = "project-bravo-tfstate"
    key          = "test/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
