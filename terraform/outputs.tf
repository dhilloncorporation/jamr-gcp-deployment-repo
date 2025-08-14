# ValueLadder Infrastructure - Root Outputs
# This file combines outputs from both networking and database modules

# Project Information
output "project_info" {
  description = "GCP Project information"
  value = {
    project_id     = local.gcp_project_id
    project_name   = local.gcp_project_name
    project_number = local.gcp_project_number
  }
}

# Network Information (from networking module)
output "vpc_name" {
  description = "Name of the VPC"
  value       = module.networking.vpc_name
}

output "vpc_id" {
  description = "ID of the VPC"
  value       = module.networking.vpc_id
}

output "vpc_self_link" {
  description = "Self-link of the VPC"
  value       = module.networking.vpc_self_link
}

# Web Subnet (Public-facing)
output "web_subnet_name" {
  description = "Name of the web subnet"
  value       = module.networking.web_subnet_name
}

output "web_subnet_id" {
  description = "ID of the web subnet"
  value       = module.networking.web_subnet_id
}

output "web_subnet_cidr" {
  description = "CIDR range of the web subnet"
  value       = module.networking.web_subnet_cidr
}

# App Subnet (Controlled access)
output "app_subnet_name" {
  description = "Name of the app subnet"
  value       = module.networking.app_subnet_name
}

output "app_subnet_id" {
  description = "ID of the app subnet"
  value       = module.networking.app_subnet_id
}

output "app_subnet_cidr" {
  description = "CIDR range of the app subnet"
  value       = module.networking.app_subnet_cidr
}

# Database Subnet (Private)
output "db_subnet_name" {
  description = "Name of the database subnet"
  value       = module.networking.db_subnet_name
}

output "db_subnet_id" {
  description = "ID of the database subnet"
  value       = module.networking.db_subnet_id
}

output "db_subnet_cidr" {
  description = "CIDR range of the database subnet"
  value       = module.networking.db_subnet_cidr
}

# Legacy outputs for backward compatibility
output "subnet_name" {
  description = "Name of the main subnet (web subnet)"
  value       = module.networking.subnet_name
}

output "subnet_id" {
  description = "ID of the main subnet (web subnet)"
  value       = module.networking.subnet_id
}

output "subnet_cidr" {
  description = "CIDR range of the main subnet (web subnet)"
  value       = module.networking.subnet_cidr
}

# Security Information (from networking module)
output "service_account_email" {
  description = "Email of the service account"
  value       = module.networking.service_account_email
}

output "service_account_name" {
  description = "Name of the service account"
  value       = module.networking.service_account_name
}

# Database Information (from database module)
output "database_instance_name" {
  description = "Name of the Cloud SQL instance"
  value       = module.database.database_instance_name
}

output "database_name" {
  description = "Name of the database"
  value       = module.database.database_name
}

output "database_public_ip" {
  description = "Public IP address of the database"
  value       = module.database.database_instance_public_ip_address
}

# Infrastructure Summary
output "infrastructure_summary" {
  description = "Summary of deployed infrastructure"
  value = {
    project_id      = local.gcp_project_id
    project_name    = local.gcp_project_name
    environment     = local.environment
    region          = local.gcp_region
    zone            = local.gcp_zone
    vpc_name        = module.networking.vpc_name
    subnet_name     = module.networking.subnet_name
    database_name   = module.database.database_name
    deployment_type = "Networking + Database"
    application_name = local.application_name
  }
}

# Network Configuration for Applications
output "network_config" {
  description = "Network configuration for application deployment"
  value = {
    vpc_name      = module.networking.vpc_name
    web_subnet    = {
      name = module.networking.web_subnet_name
      id   = module.networking.web_subnet_id
      cidr = module.networking.web_subnet_cidr
      purpose = "Public-facing web tier"
    }
    app_subnet    = {
      name = module.networking.app_subnet_name
      id   = module.networking.app_subnet_id
      cidr = module.networking.app_subnet_cidr
      purpose = "Application tier with controlled access"
    }
    db_subnet     = {
      name = module.networking.db_subnet_name
      id   = module.networking.db_subnet_id
      cidr = module.networking.db_subnet_cidr
      purpose = "Private database tier"
    }
    region        = local.gcp_region
    zone          = local.gcp_zone
  }
}

# Database Configuration for Applications
output "database_config" {
  description = "Database configuration for application deployment"
  value = {
    instance_name = module.database.database_instance_name
    database_name = module.database.database_name
    public_ip     = module.database.database_instance_public_ip_address
    region        = local.gcp_region
    project_id    = local.gcp_project_id
  }
}

# Complete Infrastructure Variables for Other Projects
output "infra_variables" {
  description = "Complete infrastructure variables for other projects"
  value = {
    # Project Configuration
    gcp_project_id     = local.gcp_project_id
    gcp_project_name   = local.gcp_project_name
    gcp_project_number = local.gcp_project_number
    gcp_region         = local.gcp_region
    gcp_zone           = local.gcp_zone
    
    # Network Configuration
    vpc_name           = module.networking.vpc_name
    vpc_id             = module.networking.vpc_id
    vpc_self_link      = module.networking.vpc_self_link
    subnet_name        = module.networking.subnet_name
    subnet_id          = module.networking.subnet_id
    subnet_cidr        = module.networking.subnet_cidr
    
    # Security Configuration
    service_account_email = module.networking.service_account_email
    service_account_name  = module.networking.service_account_name
    
    # Database Configuration
    database_instance_name = module.database.database_instance_name
    database_name         = module.database.database_name
    database_public_ip    = module.database.database_instance_public_ip_address
    
    # Environment Configuration
    environment          = local.environment
    application_name     = local.application_name
    
    # Firewall Tags
    firewall_tags = local.network_tags
    
    # Network CIDR Ranges
    network_cidrs = {
      vpc_cidr    = local.vpc_cidr
      subnet_cidr = local.subnet_cidr
    }
  }
}
