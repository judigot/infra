# Existing-zone A record

This blueprint manages exactly one non-apex IPv4 A record in a preexisting public
Route 53 zone. It never creates the zone, EC2, TLS, security groups, or a state
backend. It checks the expected authoritative delegation before using the zone,
does not allow overwrite on creation, and prevents Terraform destruction.
These protections do not prevent all out-of-band DNS changes.

## Desktop record checkpoint

On December 26, 2026, the owner authorized the single
`desktop.judigot.com.` -> `3.15.222.6` A record with TTL 300. Terraform v1.17.3
and signed AWS provider v5.100.0 applied a saved, validated plan of one creation,
zero changes and zero destroys. The provider completed its propagation waiter;
Route 53 readback, all four authoritative nameservers, and two public DNS
resolvers returned the exact result. The apex remained NS/SOA only.

This is a source-only representation of that already-created record.
**Do not run a fresh apply, even if the plan proposes one create.**
The original isolated local state still owns the live record at
`aws_route53_record.desktop`. This blueprint uses
`module.record.aws_route53_record.this`. Do not establish two state owners.

## Authorized state handoff (not performed)

- Retain the original private state and lockfile securely; verify it contains
  exactly the expected record. Do not copy it into Git, a chat, or an artifact.
- From the repo root, use the existing Makefile export workflow:
  `make export WORKSPACE=workspace/personal/config-desktop-dns`.
  Follow the repository's durable deployment and environment configuration
  conventions. Configure only a separately approved, existing private,
  encrypted, versioned S3 backend with a dedicated record-specific key and
  locking, or another already-approved isolated remote state mechanism.
  Do not create a bucket or change backend permissions as part of this checkpoint.
- During a separately authorized migration, stop all operations against the
  old state. Use the exact original state and provider lockfile, back it up
  privately, and migrate to the chosen backend with Terraform's
  `init -migrate-state`. With the new configuration and exclusive lock,
  move its address using
  `terraform state mv aws_route53_record.desktop module.record.aws_route53_record.this`.
  Confirm the state is solely managed at the new address, the live record is
  unchanged, and the old backend is retired from use.
- If the original state is irrecoverable, only after confirming no active state
  owns this record, import it into the dedicated initialized backend, for
  example `terraform import -var-file=<approved-vars> module.record.aws_route53_record.this <verified-zone-id>_desktop.judigot.com_A`.
  Verify the exact hosted zone from the public name and nameservers first.
  Never use import as a way to duplicate a still-managed record.
- Require a reviewed plan that is a no-op for resources (zero creations,
  modifications and deletions) and independently verify DNS before considering
  migration complete. If a plan proposes any resource operation, stop.
  Future record updates require explicit owner authorization.

Supply only scoped AWS credentials through an authorized profile or process
environment. Do not commit credentials, real tfvars, saved plans or state.
