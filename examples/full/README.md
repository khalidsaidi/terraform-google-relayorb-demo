# Full Example

Shows all major knobs for demo posture, service sizing, allowlists, and alert thresholds.

Before apply:

- Configure required Secret Manager secrets for metrics bearer tokens.
- Ensure image URIs reference published images.
- Configure remote state backend during `terraform init` (for CI/idempotent applies).

Run:

```bash
terraform init
terraform apply
```
