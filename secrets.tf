resource "local_file" "db_pass" {
    depends_on = [
        terraform_data.directories
        ]
    filename = "${path.module}/secrets/db_password.txt"
    content = "${var.db_password}"
}