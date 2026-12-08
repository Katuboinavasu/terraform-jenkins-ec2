

# Create Security Group
resource "aws_security_group" "web_sg" {
  name        = "terraform-ec2-automatic-creation"
  description = "Allow HTTP traffic"

  ingress {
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
}

# Create one EC2 instance
resource "aws_instance" "web" {
  ami           = "ami-03131b864b200af53"
  instance_type = "t3.micro"

  vpc_security_group_ids = [aws_security_group.web_sg.id]

  user_data = <<-EOF
    #!/bin/bash
    dnf install -y httpd
    systemctl enable --now httpd

    cat > /var/www/html/index.html <<'HTML'
    <!DOCTYPE html>
    <html>
    <head>
      <title>My DevOps Project</title>
      <style>
        body {
          background: #eaf2ff;
          font-family: Arial;
          text-align: center;
          padding-top: 100px;
        }
        h1 { color: #1565c0; }
      </style>
    </head>
    <body>
      <h1>Welcome to My DevOps Project!</h1>
      <h2>Deployed using Terraform and Jenkins</h2>
      <p>Apache Web Server Running Successfully!</p>
    </body>
    </html>
    HTML
  EOF

  tags = {
    Name = "Terraform-Web-Server"
  }
}
