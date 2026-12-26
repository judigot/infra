# Existing-zone apex A record

Manages exactly one A record at the apex of an existing public zone, with
expected authoritative delegation, no overwrite on create, and destruction
protection. No hosted zone, EC2, security group, TLS, or backend creation.
The separate desktop record remains in its separate workspace and state.

On December 27, 2026 (Asia/Manila), the owner requested the bare
`judigot.com.` hostname for JARVIS. A private isolated EC2 Terraform
workspace was initialized with signed Terraform 1.17.3 and AWS provider
5.100.0. The exact apex-only saved plan shows one proposed A record
`judigot.com.` -> `3.15.222.6` TTL 300, zero updates and zero deletes.
The existing apex NS/SOA and authoritative delegation were read and verified.
**This source checkpoint does not record an apply or authorize a fresh apply.**
The operator must verify the intended application build and Nginx virtual
host before the owner approves applying that exact saved plan.

If the isolated EC2 root later applies the record, it owns it at
`aws_route53_record.apex`. This modular blueprint references
`module.record.aws_route53_record.this`. Do not establish a duplicate state
owner. The desktop DNS record is already transferred to its separate Termux
state, and must not be imported or updated here.

Use the existing Makefile export workflow and a separately approved isolated
remote backend for a future migration. Freeze the existing apex state if it
exists, retain private state and lockfile backup, migrate with
`terraform init -migrate-state`, and move the old address with
`terraform state mv aws_route53_record.apex module.record.aws_route53_record.this`
under exclusive lock. Require a verified resource no-op plan before retiring
the old state. Never run apply from an empty state if the record already
exists. Only if the prior owner definitely no longer exists and state cannot
be recovered, import the exact existing apex record into the approved
isolated backend. No state, credentials, real tfvars or plans belong in Git.

This is a staged modular source representation, not a claim of a newly
validated deployment. No provider apply, state import/migration, or new
backend is performed by this repository change.
