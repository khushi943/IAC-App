module "ec2_instance" {

  source = "./modules/ec2"

  instance_type = var.instance_type
  volume_size   = var.volume_size
  ssh_allowed_ip = var.ssh_allowed_ip

}