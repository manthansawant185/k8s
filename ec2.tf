resource "aws_instance" "k8s_instance" {
  subnet_id                   = aws_subnet.aws_subnet.id
  ami                         = "ami-0960c2f9139091f16"
  instance_type               = "t3.small"
  vpc_security_group_ids      = [aws_security_group.k8s_sg.id]
  key_name                    = "linux-all-key-pair"
  associate_public_ip_address = true
  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install git -y
    yum install docker -y
    usermod -aG docker $USER
    newgrp docker
    EOF

  tags = {
    Name = "k8s_instance"
  }


}