# Minimal Example

Deploys the anonymous RelayOrb demo stack in a single project/region with default guardrails.

Before apply:

- Create the metrics token secrets expected by the module defaults:
  - `relayorb-demo-gateway-metrics-token`
  - `relayorb-demo-registry-metrics-token`
  - `relayorb-demo-worker-metrics-token`
- Push/publish the container images referenced in `main.tf`.

Run:

```bash
terraform init
terraform apply
```
