 resource "aws_ebs_volume" "my_ebs" {
    availability_zone = aws_instance.harleyec2.availability_zone
    size              = 2

    tags = {
      Name = "MyEBSVolume"
    }
  }

  resource "aws_volume_attachment" "ebs_att" {
    device_name = "/dev/sdh"
    volume_id   = aws_ebs_volume.my_ebs.id
    instance_id = aws_instance.harleyec2.id
  }

