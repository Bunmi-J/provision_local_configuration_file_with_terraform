locals {
  comment = "${var.project_details} -${var.environment} stage"
}

resource "local_file" "app_config" {
    depends_on = [
        terraform_data.directories
        ]
    
    filename = "${path.module}/config/app.conf"
    content = <<EOF
    ${local.comment}
    APP_NAME = ${var.app_name}
    APP_ENV = ${var.environment}
    APP_PORT= 5432
    DATABASE_CONFIG_FILE=${local_file.database_config.filename}
    "This app uses postgresql and ${data.local_file.general.filename}"

    EOF
    
    lifecycle {
      ignore_changes = [content]
      prevent_destroy = true
    }
}

resource "local_file" "database_config" {
    depends_on = [
        terraform_data.directories
        ]
    
    filename = "${path.module}/config/database.conf"
    content = <<EOF
    DATABASE_TYPE=${var.database_type}
    DATABASE_NAME=${var.db_name}
    DATABASE_USERNAME=${var.db_user}
    DATABASE_PASSWORD=${var.db_password}
    EOF
}


resource "terraform_data" "directories" {
  provisioner "local-exec" {
    command = <<EOF
    mkdir -p config secrets reports
    EOF
  }
}


data "local_file" "general" {
  filename = "general_info.txt"
}

resource "local_file" "general_file" {
  filename = "${path.module}/reports/general_informa.txt"
  content = data.local_file.general.content
}