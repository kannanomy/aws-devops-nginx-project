resource "aws_launch_template" "nginx" {
  name_prefix   = "nginx-template"
  image_id      = "ami-079b5e5b3971bd10d"
  instance_type = "t2.micro"

  user_data = base64encode(<<EOF
#!/bin/bash
yum install nginx -y
systemctl start nginx
systemctl enable nginx
echo "Hello from Auto Scaling + GitHub" > /usr/share/nginx/html/index.html
EOF
)
}

resource "aws_autoscaling_group" "asg" {
  desired_capacity    = 2
  max_size            = 3
  min_size            = 1
  vpc_zone_identifier = [
    aws_subnet.public1.id,
    aws_subnet.public2.id
  ]

  launch_template {
    id      = aws_launch_template.nginx.id
    version = "$Latest"
  }
}