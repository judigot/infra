module "identity" {
  source       = "../../../modules/aws/iam-ec2-identity"
  name         = var.name
  description  = var.description
  role_tags    = var.role_tags
  profile_tags = var.profile_tags
}
