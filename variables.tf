
variable "environment" {
    default = "dev"
}




variable "app_name" {
  default = "commit_app"
}

variable "db_name" {
  default = "commit_db"
}

variable "db_user" {
  default = "****8"
}

variable "db_password" {
  default   = "********"
  sensitive = true
}

 variable "deploy_title" {
    default = "Commit DB Report"
 }

 variable "deploy_date" {
    default = "23rd July 2026"
 }

 variable "deploy_author" {
    default = "Engineer Bunmi"
 }

 variable "database_type" {
    default = "postgresql"
 }

 variable "team" {
    default = "Commit or Bounce"
 }
    

variable "project_details" {
    type = string
    description = "This is describes the project details"
    default = "Commit Database Development at"
}

variable "update" {
    type = string
    description = "An update on the project"
}