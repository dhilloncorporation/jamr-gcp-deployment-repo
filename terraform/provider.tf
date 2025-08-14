terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.0.0"
    }
  }
  required_version = ">= 1.0.0"
}

provider "google" {
  project = local.gcp_project_id
  region  = local.gcp_region
  zone    = local.gcp_zone
}

provider "random" {
  # Random provider for generating secure passwords
}
