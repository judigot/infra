variable "zone_id" { type = string }

variable "record_name" {
  type        = string
  description = "Fully qualified alias DNS name."
}

variable "target" {
  type        = string
  description = "Fully qualified canonical DNS name."
}

variable "ttl" {
  type    = number
  default = 300
  validation {
    condition     = var.ttl >= 60 && var.ttl == floor(var.ttl)
    error_message = "Provide an integer TTL of at least 60 seconds."
  }
}
