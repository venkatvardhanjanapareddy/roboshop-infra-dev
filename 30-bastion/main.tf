resource "aws_instance" "example" {
  ami           = data.aws_ami.joindevops.id
  instance_type = var.instance_type
  subnet_id     = local.public_subnet_id
  vpc_security_group_ids = [ local.bastion_sg_id ]

  iam_instance_profile = aws_iam_instance_profile.bastion.name #iam profile

    user_data = templatefile("${path.module}/bastion.sh.tftpl", {
       partition_number = 4
       extra_disk_space  = 20
    })
    user_data_replace_on_change = true

  root_block_device {
    volume_type = "gp3"
    volume_size = 50
    tags = local.common_tags
  }

 tags = local.common_tags
}