variable "aws_profile" {
  type        = string
  default     = null
  description = "Optional AWS CLI profile; omit to use the authorized process environment."
}

variable "region" { type = string }

variable "domain_name" {
  type = string
  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9.-]*[a-z0-9])?$", var.domain_name)) && !strcontains(var.domain_name, "..")
    error_message = "Provide the existing public domain without a trailing dot."
  }
}

variable "expected_name_servers" {
  type        = set(string)
  description = "Independently verified authoritative nameservers, without trailing dots."
  validation {
    condition     = length(var.expected_name_servers) > 0
    error_message = "Expected authoritative nameservers are required."
  }
}

variable "record_label" {
  type = string
  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", var.record_label))
    error_message = "Provide one non-apex DNS label."
  }
}

variable "ipv4_address" { type = string }

variable "ttl" {
  type    = number
  default = 300
}
