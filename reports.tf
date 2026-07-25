resource "local_file" "commitDB_report" {

    depends_on = [
        terraform_data.directories]
    
    filename = "${path.module}/reports/deployment_report.txt"
    content = <<EOF
    DEPLOYMENT_TITLE=${var.deploy_title}
    DEPLOYMENT_DATE=${var.deploy_date}
    DEPLOYMENT_AUTHOR=${var.deploy_author}
    DEPLOYMENT_TEAM = ${var.team}
    EOF
}