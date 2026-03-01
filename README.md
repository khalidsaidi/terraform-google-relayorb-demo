# terraform-google-relayorb-demo

Terraform module for deploying the RelayOrb anonymous public demo on GCP Cloud Run with an external load balancer and Cloud Armor, while keeping registry/worker private behind Cloud Run IAM.

## What this module deploys

- Cloud Run services:
  - `relayorb-gateway-demo` (LB-only ingress)
  - `relayorb-registry-demo` (private)
  - `relayorb-rag-demo` (private)
  - `relayorb-metrics-scraper-demo` (private)
- Service accounts and required IAM bindings for service-to-service auth.
- Secret Manager IAM bindings for metrics bearer tokens.
- External HTTP(S) load balancer resources:
  - global IP, serverless NEG, backend service, URL map, proxies, forwarding rules
- Cloud Armor policy with per-IP throttling.
- Monitoring alert policies for gateway 5xx, 429 spikes, and p95 latency.

## Security defaults

- Anonymous demo mode is constrained at the gateway (`AUTH_MODE=none` in demo context only).
- Gateway ingress is restricted to `INGRESS_TRAFFIC_INTERNAL_LOAD_BALANCER`.
- Registry and worker invoker roles are restricted to runtime service accounts.
- Metrics endpoints remain bearer-protected.

## Usage

Current (pre-Registry publish):

```hcl
module "relayorb_demo" {
  source = "git::https://github.com/khalidsaidi/terraform-google-relayorb-demo.git?ref=v0.1.0"

  project_id = "relayorb-demo"

  gateway_image  = "ghcr.io/khalidsaidi/relayorb-gateway:v0.1.1"
  registry_image = "ghcr.io/khalidsaidi/relayorb-registry:v0.1.1"
  worker_image   = "ghcr.io/khalidsaidi/relayorb-rag:v0.1.1"
  scraper_image  = "ghcr.io/khalidsaidi/relayorb-metrics-scraper:v0.1.1"
}
```

Planned (after Terraform Registry publish):

```hcl
module "relayorb_demo" {
  source  = "khalidsaidi/relayorb-demo/google"
  version = "0.1.0"

  project_id = "relayorb-demo"

  gateway_image  = "ghcr.io/khalidsaidi/relayorb-gateway:v0.1.1"
  registry_image = "ghcr.io/khalidsaidi/relayorb-registry:v0.1.1"
  worker_image   = "ghcr.io/khalidsaidi/relayorb-rag:v0.1.1"
  scraper_image  = "ghcr.io/khalidsaidi/relayorb-metrics-scraper:v0.1.1"
}
```

## Inputs and outputs

This module documents inputs in `variables.tf` and outputs in `outputs.tf`, including:

- `demo_http_url`
- `demo_https_url`
- `gateway_service_url`
- `registry_service_url`
- `worker_service_url`
- `scraper_service_url`

## Examples

- `examples/minimal`
- `examples/full`

## Notes

- Configure Terraform backend separately during `terraform init`; this module does not manage backend state buckets.
- Required Secret Manager secrets must already exist before apply.
