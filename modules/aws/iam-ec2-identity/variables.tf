variable "name" {
  type        = string
  description = "Stable name shared by the EC2 role and instance profile."
  validation {
    condition     = can(regex("^[A-Za-z0-9+=,.@_-]{1,64}$", var.name))
    error_message = "Provide a valid 1-64 character IAM role name."
  }
}
variable "description" {
  type = string
}
variable "role_tags" {
  type    = map(string)
  default = {}
}
variable "profile_tags" {
  type    = map(string)
  default = {}
}
