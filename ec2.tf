resource "aws_instance" "harleyec2" {
  ami             = var.ami_name
  instance_type   = var.instance_type
  key_name        = "harley_davidson"
  security_groups = ["Harley-sg"]
  tags = {
    Name = var.tag_name
    Env  = "dev"

  }
}
 