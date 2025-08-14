# Database Module - Cloud SQL Infrastructure

# Generate secure passwords for database users
resource "random_password" "admin_password" {
  length  = 16
  special = true
  upper   = true
  lower   = true
  numeric = true
}

resource "random_password" "app_user_password" {
  length  = 16
  special = true
  upper   = true
  lower   = true
  numeric = true
}

# Cloud SQL Instance
resource "google_sql_database_instance" "main" {
  name             = "${var.application_name}-db-${var.environment}"
  database_version = var.database_version
  region           = var.region
  
  # Machine Configuration
  settings {
    tier                        = var.database_tier
    availability_type           = var.availability_type
    disk_autoresize            = true
    disk_autoresize_limit      = 0  # No limit
    disk_size                  = var.disk_size
    disk_type                  = var.disk_type
    
    # Database Flags
    database_flags {
      name  = "max_connections"
      value = "100"
    }
    # Note: innodb_buffer_pool_size removed - requires minimum 3840 MB memory
    # Current tier (db-f1-micro) has 1024 MB memory
    
    # User Labels
    user_labels = {
      project     = var.project_name
      environment = var.environment
      application = var.application_name
      managed_by  = "terraform"
      owner       = "valueladder"
      component   = "database"
    }
    
    # IP Configuration
    ip_configuration {
      ipv4_enabled                                  = true
      private_network                               = null  # Will be set to VPC if available
      allocated_ip_range                            = null
      # Note: enable_private_path_for_google_cloud_services removed - not compatible with public IP
      
      # Authorized Networks (whitelist approach)
      # Note: VPC network (10.0.0.0/16) is automatically included by Cloud SQL
      # Only add external IPs that need access
      authorized_networks {
        name  = "your-home"
        value = "14.137.217.165/32"  # Your home IP address
      }
    }
    
    # Backup Configuration
    backup_configuration {
      enabled                        = true
      start_time                     = "02:00"  # 2 AM UTC
      binary_log_enabled            = true  # Enables point-in-time recovery for MySQL
      transaction_log_retention_days = 7
      
      backup_retention_settings {
        retained_backups = 7
        retention_unit   = "COUNT"
      }
    }
    
    # Maintenance Window
    maintenance_window {
      day          = 7  # Sunday
      hour         = 3  # 3 AM UTC
      update_track = "stable"
    }
  }
  
  # Deletion Protection
  deletion_protection = false  # Set to true for production
  
  # Lifecycle
  lifecycle {
    prevent_destroy = false  # Set to true for production
  }
}

# Database
resource "google_sql_database" "main" {
  name      = var.database_name
  instance  = google_sql_database_instance.main.name
  charset   = var.database_charset
  collation = var.database_collation
}

# Root User (Superuser)
resource "google_sql_user" "root" {
  name     = var.root_user_name
  instance = google_sql_database_instance.main.name
  password = var.root_user_password
  host     = var.root_user_host   # Uses host from jamr-properties.tf
  type     = "BUILT_IN"
}

# Admin User
resource "google_sql_user" "admin" {
  name     = var.admin_user_name
  instance = google_sql_database_instance.main.name
  password = random_password.admin_password.result
  host     = var.admin_user_host   # Uses host from jamr-properties.tf
  type     = "BUILT_IN"
}

# Application User
resource "google_sql_user" "app_user" {
  name     = var.app_user_name
  instance = google_sql_database_instance.main.name
  password = random_password.app_user_password.result
  host     = var.app_user_host   # Uses host from jamr-properties.tf
  type     = "BUILT_IN"
}
