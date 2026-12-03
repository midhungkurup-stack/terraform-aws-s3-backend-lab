resource "aws_key_pair" "lab_key" {
  key_name   = "tf-lab-key"
  public_key = file("~/.ssh/tf-lab-key.pub")
}

resource "aws_security_group" "lab_sg" {
  name        = "tf-lab-ssh-sg"
  description = "Allow SSH and HTTP from allowed IP"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
