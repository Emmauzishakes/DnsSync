data "aws_route53_zone" "main" {
  name = var.domain_name
  private_zone = false
}

# resource "aws_route53_record" "root" {
#   zone_id = data.aws_route53_zone.main.zone_id
#   name = var.domain_name
#   type = "A"
#   ttl = 300

#   records = [var.web_server_ip]
# }

resource "aws_route53_record" "root" {
  zone_id = data.aws_route53_zone.main.zone_id

  name = var.domain_name
  type = "A"

  alias {
    name                   = aws_lb.main.dns_name
    zone_id                = aws_lb.main.zone_id
    evaluate_target_health = true
  }
}

# resource "aws_route53_record" "www" {
#   zone_id = data.aws_route53_zone.main.zone_id
#   name = "www${var.domain_name}"
#   type = "CNAME"
#   ttl = 300

#   records = [var.domain_name]
# }

resource "aws_route53_record" "www" {
  zone_id = data.aws_route53_zone.main.zone_id

  name = "www.${var.domain_name}"
  type = "A"

  alias {
    name                   = aws_lb.main.dns_name
    zone_id                = aws_lb.main.zone_id
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "verification" {
  zone_id = data.aws_route53_zone.main.zone_id
  name = var.domain_name
  type = "TXT"
  ttl = 300

  records = [
    "\"terraform-managed-domain\""
  ]
}

resource "aws_route53_record" "primary" {
  zone_id = data.aws_route53_zone.main.zone_id
  name = var.domain_name
  type = "A"
  set_identifier = "primary"

  failover_routing_policy {
    type = "PRIMARY"
  }

  health_check_id = aws_route53_health_check.primary.id

  alias {
    name                   = aws_lb.main.dns_name
    zone_id                = aws_lb.main.zone_id
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "secondary" {
  zone_id = data.aws_route53_zone.main.zone_id
  name = var.domain_name
  type = "A"
  set_identifier = "secondary"

  failover_routing_policy {
    type = "SECONDARY"
  }

  alias {
    name                   = aws_lb.backup.dns_name
    zone_id                = aws_lb.backup.zone_id
    evaluate_target_health = true
  }
}