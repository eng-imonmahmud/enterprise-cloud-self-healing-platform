resource "aws_security_group" "ec2_sg" {
  name        = "IncidentResponseEC2SG"
  description = "Security group for the Incident Response EC2 instance"
  vpc_id      = data.aws_vpc.default.id

  # No ingress rules needed, we will connect via SSM Session Manager

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "app_server" {
  ami                         = var.ami_id != "" ? var.ami_id : data.aws_ami.amazon_linux_2023.id
  instance_type               = var.instance_type
  subnet_id                   = local.selected_subnet_id
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = true # Required for internet access to SSM in default VPC without NAT Gateway

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y stress-ng
              EOF

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required" # IMDSv2
  }

  tags = {
    Name = "SelfHealingAppServer"
  }
}
