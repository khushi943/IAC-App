

data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

}

data "aws_availability_zones" "available" {}



resource "aws_kms_key" "ebs_kms" {

  description             = "KMS key for encrypting EBS volumes"
  deletion_window_in_days = 7

}



resource "aws_instance" "server" {

  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  associate_public_ip_address = true
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  key_name = aws_key_pair.ec2_key.key_name

  tags = {
    Name = "test-ec2"
  }

}



resource "aws_ebs_volume" "extra_volume" {

  availability_zone = data.aws_availability_zones.available.names[0]

  size = var.volume_size

  encrypted  = true
  kms_key_id = aws_kms_key.ebs_kms.arn

  tags = {
    Name = "terraform-encrypted-ebs"
  }

}


resource "aws_volume_attachment" "ebs_attach" {

  device_name = "/dev/sdf"
  volume_id   = aws_ebs_volume.extra_volume.id
  instance_id = aws_instance.server.id

}


resource "aws_security_group" "ec2_sg" {

  name = "ec2-ssh-sg"

  ingress {
    description = "Allow SSH from specific IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_allowed_ip]
  }


ingress {
  description = "Allow API access"
  from_port   = 8081
  to_port     = 8081
  protocol    = "tcp"
  cidr_blocks = [var.ssh_allowed_ip]
}


  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

}


resource "aws_key_pair" "ec2_key" {
  key_name   = "test-ec2-key"
  public_key = file("~/.ssh/id_rsa.pub")
}
