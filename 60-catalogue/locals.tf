locals {
  ami_id = data.aws_ami.joindevops.id
  catalogue_sg_id = data.aws_ssm_parameter.catalogue_sg_id.value
  common_name= "${var.project}-${var.environment}"
  common_tags= {
    Project = var.project
    Environment = var.environment
    Terraform = "true"
  }
}