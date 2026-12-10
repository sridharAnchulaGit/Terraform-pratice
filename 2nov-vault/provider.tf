provider "aws" {
    region = "us-east-1"
}

provider "vault" {
    token = var.vault_token
    address = "http://127.0.0.1:8200"
  
}