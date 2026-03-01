terraform {
  required_version = ">= 1.6.0"
}

provider "google" {
  project = "relayorb-demo"
  region  = "us-central1"
}

module "relayorb_demo" {
  source = "../.."

  project_id      = "relayorb-demo"
  region          = "us-central1"
  release_version = "v0.1.1"

  gateway_service_name  = "relayorb-gateway-demo"
  registry_service_name = "relayorb-registry-demo"
  worker_service_name   = "relayorb-rag-demo"
  scraper_service_name  = "relayorb-metrics-scraper-demo"

  gateway_service_account_id  = "relayorb-gateway-demo-sa"
  registry_service_account_id = "relayorb-registry-demo-sa"
  worker_service_account_id   = "relayorb-rag-demo-sa"
  scraper_service_account_id  = "relayorb-otel-scraper-demo-sa"

  gateway_image  = "ghcr.io/khalidsaidi/relayorb-gateway:v0.1.1"
  registry_image = "ghcr.io/khalidsaidi/relayorb-registry:v0.1.1"
  worker_image   = "ghcr.io/khalidsaidi/relayorb-rag:v0.1.1"
  scraper_image  = "ghcr.io/khalidsaidi/relayorb-metrics-scraper:v0.1.1"

  demo_allowed_capabilities         = ["rag.search@v1", "demo.echo@v1"]
  demo_max_request_bytes            = 32768
  demo_rate_limit_per_minute        = 30
  demo_rate_limit_burst             = 10
  demo_cache_ttl_seconds            = 45
  cloud_armor_rate_limit_per_minute = 60

  gateway_max_instances = 5
  worker_max_instances  = 3

  alert_gateway_5xx_ratio      = 0.10
  alert_gateway_429_per_second = 1
  alert_gateway_p95_latency_ms = 4000

  # Optional: set custom domain after DNS points to demo_lb_ip
  demo_domain_name = ""
}
