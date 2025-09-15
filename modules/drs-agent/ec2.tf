resource "aws_instance" "ec2_1" {
  ami                         = "ami-0d9a665f802ae6227"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.subnet_a.id
  key_name                    = "devops"
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.drs_instance_profile.name

  root_block_device {
    volume_size           = 8
    volume_type           = "gp3"
    delete_on_termination = true
  }

  tags = { Name = "ec2-1" }
}

resource "aws_instance" "ec2_2" {
  ami                         = "ami-0d9a665f802ae6227"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.subnet_b.id
  key_name                    = "devops"
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.drs_instance_profile.name

  root_block_device {
    volume_size           = 8
    volume_type           = "gp3"
    delete_on_termination = true
  }

  tags = { Name = "ec2-2" }
}
