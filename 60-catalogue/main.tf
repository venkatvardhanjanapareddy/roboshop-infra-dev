resource "aws_instance" "catalogue" {
  ami = local.ami_id
  instance_type = var.instance
  vpc_security_group_ids = [ local.catalogue_sg_id ]

  tags = {
    
  }
}