# EC2 workload identity example

This example uses a reusable complete Terraform configuration for an EC2-trusted IAM role and instance profile, without AWS service permissions. The role is intended for external workload identity providers that verify AWS STS signatures. It does not create an EC2 instance, secret, external identity configuration, or other billable cloud resources.

Use placeholders only in committed examples. Supply the actual AWS account, name, region, and relevant nonsecret tags in the ignored environment values file. Keep state and plans private. Configure external provider trust separately to the exact IAM role and account. Never publish personal customer configuration, secret IDs or credential material.

From the repository root:

```bash
make validate WORKSPACE=workspace/default/example-ec2-identity
```

For an existing role and instance profile, establish a single isolated Terraform state backend and adopt the existing resources into that state before planning changes. The resource addresses are `module.identity.aws_iam_role.this` and `module.identity.aws_iam_instance_profile.this`. Do not manage the same AWS identity in two states. Inspect a no-change plan before any authorized apply. Both resources use prevent_destroy to protect the shared identity from ephemeral compute cleanup; a separate explicit change is needed if removal is intended.
