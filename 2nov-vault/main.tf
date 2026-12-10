resource "aws_db_instance" "sridhar_rds" {
  allocated_storage = 20
  engine             = "mysql"
  instance_class     = "db.t3.micro"

  username = data.vault_kv_secret_v2.vault_secrets.data["db_username"]
  password = data.vault_kv_secret_v2.vault_secrets.data["db_password"]

  skip_final_snapshot = true
}