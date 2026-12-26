variable "zone_id" {
  type        = string
  description = "Existing public Route 53 hosted-zone ID."
}

variable "record_name" {
  type        = string
  description = "Fully qualified DNS record name."
}

variable "ipv4_address" {
  type        = string
  description = "One IPv4 address for the A record."
  validation {
    condition     = can(cidrnetmask("${var.ipv4_address}/32"))
    error_message = "Provide a valid IPv4 address."
  }
}

variable "ttl" {
  type        = number
  description = "Record TTL in seconds."
  default     = 300
  validation {
    condition     = var.ttl >= 60 && var.ttl == floor(var.ttl)
    error_message = "Provide an integer TTL of at least 60 seconds."
  }
}
