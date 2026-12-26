data "aws_route53_zone" "this" {
  name         = var.domain_name
  private_zone = false

  lifecycle {
    postcondition {
      condition     = toset([for ns in self.name_servers : trimsuffix(ns, ".")]) == var.expected_name_servers
      error_message = "Public hosted-zone delegation does not match the independently verified nameservers."
    }
  }
}

module "record" {
  source = "../../../modules/aws/dns-a-record"

  zone_id      = data.aws_route53_zone.this.zone_id
  record_name  = "${var.domain_name}."
  ipv4_address = var.ipv4_address
  ttl          = var.ttl
}

module "www" {
  source = "../../../modules/aws/dns-canonical-cname"

  zone_id     = data.aws_route53_zone.this.zone_id
  record_name = "www.${var.domain_name}."
  target      = "${var.domain_name}."
  ttl         = var.ttl
}
