output "hosted_zone_id" {
  value = data.aws_route53_zone.main.zone_id
}

output "domain_name" {
  value = var.domain_name
}

output "alb_dns_name" {
  value = aws_lb.main.dns_name
}

output "primary_alb_dns" {
  value = aws_lb.main.dns_name
}

output "backup_alb_dns" {
  value = aws_lb.backup.dns_name
}

output "website_url" {
  value = "http://${var.domain_name}"
}

output "www_url" {
  value = "http://www.${var.domain_name}"
}