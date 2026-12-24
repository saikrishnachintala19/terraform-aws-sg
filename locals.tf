locals {
  final_sg_name="${var.project}-${var.environment}-${var.sg_name}"
  common_tags={
    project=var.project
    Environment=var.environment
    Terraform=true
    Name=local.final_sg_name
  }
}