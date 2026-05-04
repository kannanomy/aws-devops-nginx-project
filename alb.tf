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

  # THIS IS THE IMPORTANT LINE
  target_group_arns = [aws_lb_target_group.tg.arn]
}