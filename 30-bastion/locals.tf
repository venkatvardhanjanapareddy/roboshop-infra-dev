locals {
  public_subnet_id = split(",", data.aws_ssm_parameter.public_subnet_ids.value)[0]
  bastion_sg_id = data.aws_ssm_parameter.bastion_sg_id.value
  common_name = "${var.project}-${var.environment}"
  common_tags = {
    Project = var.project
    Environment = var.environment
    Terrafrom = "true"
    Name = "${local.common_name}-bastion"
  }
}