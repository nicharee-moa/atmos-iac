module "s3" {
  source        = "../../../../modules/aws/s3"
  company_name  = var.company_name
  project_name  = var.project_name
  service_name  = var.service_name
  environment   = var.environment
  suffix        = var.suffix
  force_destroy = var.force_destroy
  tags = {
    owner = "ccoe"
    cost  = "finops"
  }
}
