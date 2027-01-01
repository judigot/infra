variable "region" { type = string }
variable "aws_profile" {
  type    = string
  default = null
}
variable "aws_account_id" {
  type = string
  validation {
    condition     = can(regex("^[0-9]{12}$", var.aws_account_id))
    error_message = "An explicit 12-digit AWS account ID is required."
  }
}
variable "name" { type = string }
variable "description" { type = string }
variable "role_tags" {
  type    = map(string)
  default = {}
}
variable "profile_tags" {
  type    = map(string)
  default = {}
}
