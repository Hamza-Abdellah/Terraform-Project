resource "aws_lb" "public_alb" {
  name               = "${var.project_name}-public-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.alb_sg_id]
  subnets            = var.public_subnets

  tags = {
    Name = "${var.project_name}-public-alb"
  }
}

resource "aws_lb" "internal_alb" {
  name               = "${var.project_name}-internal-alb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [var.alb_sg_id]
  subnets            = var.private_subnets

  tags = {
    Name = "${var.project_name}-internal-alb"
  }
}

# Public ALB Listener
resource "aws_lb_listener" "public_listener" {
  load_balancer_arn = aws_lb.public_alb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.public_tg.arn
  }
}

# Internal ALB Listener
resource "aws_lb_listener" "internal_listener" {
  load_balancer_arn = aws_lb.internal_alb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.internal_tg.arn
  }
}

# Target groups
resource "aws_lb_target_group" "public_tg" {
  name     = "${var.project_name}-public-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id
}

resource "aws_lb_target_group" "internal_tg" {
  name     = "${var.project_name}-internal-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id
}

# Targets for both ALBs
resource "aws_lb_target_group_attachment" "public_targets" {
  count            = length(var.public_instances)
  target_group_arn = aws_lb_target_group.public_tg.arn
  target_id        = element(var.public_instances, count.index)
  port             = 80
}

resource "aws_lb_target_group_attachment" "internal_targets" {
  count            = length(var.private_instances)
  target_group_arn = aws_lb_target_group.internal_tg.arn
  target_id        = element(var.private_instances, count.index)
  port             = 80
}
