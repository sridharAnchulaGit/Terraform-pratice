
data "vault_kv_secret_v2" "vault_secrets" {
    mount = "secret"
    name = "aws"
  
}