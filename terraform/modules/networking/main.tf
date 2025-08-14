# Networking Module - VPC, Subnet, Firewall

# Custom VPC for the infrastructure
resource "google_compute_network" "vpc" {
  name                    = "${var.vpc_name}-${var.environment}"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

# Web Subnet (Public-facing)
resource "google_compute_subnetwork" "web_subnet" {
  name          = "${var.vpc_name}-web-subnet-${var.environment}"
  ip_cidr_range = "10.0.1.0/24"
  network       = google_compute_network.vpc.id
  region        = var.region
  
  # Enable flow logs for network monitoring
  log_config {
    aggregation_interval = "INTERVAL_5_SEC"
    flow_sampling       = 0.5
    metadata            = "INCLUDE_ALL_METADATA"
  }
}

# App Subnet (Controlled access)
resource "google_compute_subnetwork" "app_subnet" {
  name          = "${var.vpc_name}-app-subnet-${var.environment}"
  ip_cidr_range = "10.0.2.0/24"
  network       = google_compute_network.vpc.id
  region        = var.region
  
  # Enable flow logs for network monitoring
  log_config {
    aggregation_interval = "INTERVAL_5_SEC"
    flow_sampling       = 0.5
    metadata            = "INCLUDE_ALL_METADATA"
  }
}

# Database Subnet (Private)
resource "google_compute_subnetwork" "db_subnet" {
  name          = "${var.vpc_name}-db-subnet-${var.environment}"
  ip_cidr_range = "10.0.3.0/24"
  network       = google_compute_network.vpc.id
  region        = var.region
  
  # Enable flow logs for network monitoring
  log_config {
    aggregation_interval = "INTERVAL_5_SEC"
    flow_sampling       = 0.5
    metadata            = "INCLUDE_ALL_METADATA"
  }
}

# Firewall rule for Web tier (Public HTTP/HTTPS)
resource "google_compute_firewall" "web_http_https" {
  name    = "${var.application_name}-web-allow-http-https-${var.environment}"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["web-tier", "http-server", "https-server"]
}

# Firewall rule for App tier (Controlled access)
resource "google_compute_firewall" "app_controlled_access" {
  name    = "${var.application_name}-app-controlled-access-${var.environment}"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80", "443", "8080", "8443"]  # Common app ports
  }

  source_ranges = ["0.0.0.0/0"]  # Internet access but controlled by security groups
  target_tags   = ["app-tier"]
}

# Firewall rule for internal communication
resource "google_compute_firewall" "internal" {
  name    = "${var.application_name}-allow-internal-${var.environment}"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["0-65535"]
  }
  allow {
    protocol = "udp"
    ports    = ["0-65535"]
  }
  allow {
    protocol = "icmp"
  }

  source_ranges = [var.vpc_cidr]
}

# Firewall rule for health checks
resource "google_compute_firewall" "health_check" {
  name    = "${var.application_name}-allow-health-check-${var.environment}"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  source_ranges = ["35.191.0.0/16", "130.211.0.0/22"]
  target_tags   = ["health-check"]
}

# Enhanced Firewall Rules for HTTPS
resource "google_compute_firewall" "https" {
  name    = "${var.application_name}-allow-https-${var.environment}"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["443"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["https-server"]
}

# Firewall rule for HTTP traffic
resource "google_compute_firewall" "http" {
  name    = "${var.application_name}-allow-http-${var.environment}"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["http-server"]
}

# IAM Service Account for applications
resource "google_service_account" "app_service_account" {
  account_id   = "${var.application_name}-sa-${var.environment}"
  display_name = "Service Account for ${var.application_name} in ${var.environment}"
  description  = "Service account for application deployment and management"
}

# IAM binding for basic roles
resource "google_project_iam_member" "app_log_writer" {
  project = var.project_id
  role    = "roles/logging.logWriter"
  member  = "serviceAccount:${google_service_account.app_service_account.email}"
}

resource "google_project_iam_member" "app_metric_writer" {
  project = var.project_id
  role    = "roles/monitoring.metricWriter"
  member  = "serviceAccount:${google_service_account.app_service_account.email}"
}
