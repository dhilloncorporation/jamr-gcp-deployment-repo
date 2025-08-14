# Networking Module Outputs

# VPC Information
output "vpc_name" {
  description = "Name of the VPC"
  value       = google_compute_network.vpc.name
}

output "vpc_id" {
  description = "ID of the VPC"
  value       = google_compute_network.vpc.id
}

output "vpc_self_link" {
  description = "Self-link of the VPC"
  value       = google_compute_network.vpc.self_link
}

# Subnet Information
# Web Subnet Outputs
output "web_subnet_name" {
  description = "Name of the web subnet"
  value       = google_compute_subnetwork.web_subnet.name
}

output "web_subnet_id" {
  description = "ID of the web subnet"
  value       = google_compute_subnetwork.web_subnet.id
}

output "web_subnet_cidr" {
  description = "CIDR range of the web subnet"
  value       = google_compute_subnetwork.web_subnet.ip_cidr_range
}

# App Subnet Outputs
output "app_subnet_name" {
  description = "Name of the app subnet"
  value       = google_compute_subnetwork.app_subnet.name
}

output "app_subnet_id" {
  description = "ID of the app subnet"
  value       = google_compute_subnetwork.app_subnet.id
}

output "app_subnet_cidr" {
  description = "CIDR range of the app subnet"
  value       = google_compute_subnetwork.app_subnet.ip_cidr_range
}

# Database Subnet Outputs
output "db_subnet_name" {
  description = "Name of the database subnet"
  value       = google_compute_subnetwork.db_subnet.name
}

output "db_subnet_id" {
  description = "ID of the database subnet"
  value       = google_compute_subnetwork.db_subnet.id
}

output "db_subnet_cidr" {
  description = "CIDR range of the database subnet"
  value       = google_compute_subnetwork.db_subnet.ip_cidr_range
}

# Legacy outputs for backward compatibility
output "subnet_name" {
  description = "Name of the main subnet (web subnet)"
  value       = google_compute_subnetwork.web_subnet.name
}

output "subnet_id" {
  description = "ID of the main subnet (web subnet)"
  value       = google_compute_subnetwork.web_subnet.id
}

output "subnet_cidr" {
  description = "CIDR range of the main subnet (web subnet)"
  value       = google_compute_subnetwork.web_subnet.ip_cidr_range
}

# Service Account Information
output "service_account_email" {
  description = "Email of the service account"
  value       = google_service_account.app_service_account.email
}

output "service_account_name" {
  description = "Name of the service account"
  value       = google_service_account.app_service_account.name
}

# Network Configuration for Applications
output "network_config" {
  description = "Network configuration for application deployment"
  value = {
    vpc_name    = google_compute_network.vpc.name
    web_subnet  = {
      name = google_compute_subnetwork.web_subnet.name
      cidr = google_compute_subnetwork.web_subnet.ip_cidr_range
    }
    app_subnet  = {
      name = google_compute_subnetwork.app_subnet.name
      cidr = google_compute_subnetwork.app_subnet.ip_cidr_range
    }
    db_subnet   = {
      name = google_compute_subnetwork.db_subnet.name
      cidr = google_compute_subnetwork.db_subnet.ip_cidr_range
    }
    region      = var.region
    zone        = var.zone
  }
}
