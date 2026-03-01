terraform {
  required_version = ">= 1.6.0"
}

provider "google" {
  project = "relayorb-demo"
  region  = "us-central1"
}

module "relayorb_demo" {
  source = "../.."

  project_id = "relayorb-demo"

  gateway_image  = "ghcr.io/khalidsaidi/relayorb-gateway:v0.1.1"
  registry_image = "ghcr.io/khalidsaidi/relayorb-registry:v0.1.1"
  worker_image   = "ghcr.io/khalidsaidi/relayorb-rag:v0.1.1"
  scraper_image  = "ghcr.io/khalidsaidi/relayorb-metrics-scraper:v0.1.1"
}
