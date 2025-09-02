  
data "aws_ami" "latest" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*"]

  }
    filter {
        name   = "virtualization-type"
        values = ["hvm"] 

  }
}

resource "aws_instance" "app-server" {
  ami                         =  data.aws_ami.latest.id
  instance_type               = "t2.micro"
  key_name                    = var.aws_key_name
  subnet_id                   = var.aws_subnet_public
  vpc_security_group_ids      = [aws_security_group.web_sg]

  tags = {
    Name = "Hello World"
  }
  user_data = <<-EOF
#!/bin/bash

# Update the system and install Apache
yum update -y
yum install -y httpd

# Start the Apache server and enable it at boot
systemctl start httpd
systemctl enable httpd

# Create index.html with AZ info
cat > /var/www/html/index.html <<EOF
<html>
<head>
    <title>Hello World from $(curl http://169.254.169.254/latest/meta-data/instance-id)</title>
    <style>
        body {
            background-color: #6495ED;
            color: white;
            font-size: 36px;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            font-family: Arial, sans-serif;
        }
    </style>
</head>
<body>
    <div>This instance is located in Availability Zone: $AZ</div>
</body>
</html>
EOL
EOF
}
  
