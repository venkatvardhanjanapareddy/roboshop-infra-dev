resource "aws_lb" "backend" {
  name               = "${local.common_name}-backend"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [local.backend_alb_sg_id]
  subnets            = [local.private_subnet_ids]

  enable_deletion_protection = false

  tags = merge(
    var.backend_alb_tags,
    local.common_tags,
    {
        Name = "${local.common_name}-backend-alb"
    }
  )
}

resource "aws_lb_listener" "backend" {
  load_balancer_arn = aws_lb.backend.arn
  port              = "80"
  protocol          = "HTTP"

#   default rule
  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/plain"
      message_body = "Fixed response content"
      status_code  = "200"
    }
  }
}

resource "aws_route53_record" "backend_alb" {
  zone_id = var.zone_id
  name    = "*.backend-alb-${var.environment}.${var.domain_name}" #catalogue.backend-alb-dev.vardhandaws.online
  type    = "A"
  ttl     = 1
  allow_overwrite = true

  alias {
    name = aws_lb.backend.dns_name
    zone_id = var.zone_id
    evaluate_target_health = true
  }
}
