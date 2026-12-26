resource "aws_route53_record" "this" {
  zone_id         = var.zone_id
  name            = var.record_name
  type            = "A"
  ttl             = var.ttl
  records         = [var.ipv4_address]
  allow_overwrite = false

  lifecycle {
    prevent_destroy = true
  }
}
