resource "aws_key_pair" "main" {
  key_name   = var.key_name
  public_key = var.public_key
}

resource "aws_security_group" "web" {
  count = var.use_security_group ? 1 : 0

  name        = "${var.instance_name}-sg"
  description = "Permite trafico HTTP, HTTPS y SSH"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.instance_name}-sg"
  }
}

resource "aws_instance" "web" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  key_name               = aws_key_pair.main.key_name
  vpc_security_group_ids = var.use_security_group ? [aws_security_group.web[0].id] : []

  tags = {
    Name        = var.instance_name
    Environment = "dev"
  }
}
