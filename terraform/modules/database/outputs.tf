# Database Module Outputs

# Database Instance Information
output "database_instance_name" {
  description = "Name of the Cloud SQL instance"
  value       = google_sql_database_instance.main.name
}

output "database_instance_connection_name" {
  description = "Connection name of the Cloud SQL instance"
  value       = google_sql_database_instance.main.connection_name
}

output "database_instance_self_link" {
  description = "Self-link of the Cloud SQL instance"
  value       = google_sql_database_instance.main.self_link
}

output "database_instance_public_ip_address" {
  description = "Public IP address of the Cloud SQL instance"
  value       = google_sql_database_instance.main.public_ip_address
}

output "database_instance_private_ip_address" {
  description = "Private IP address of the Cloud SQL instance"
  value       = google_sql_database_instance.main.private_ip_address
}

# Database Information
output "database_name" {
  description = "Name of the database"
  value       = google_sql_database.main.name
}

output "database_self_link" {
  description = "Self-link of the database"
  value       = google_sql_database.main.self_link
}

# Database Users
output "admin_user" {
  description = "Admin user details"
  value = {
    name     = google_sql_user.admin.name
    host     = google_sql_user.admin.host
    type     = google_sql_user.admin.type
    password = random_password.admin_password.result
  }
  sensitive = true
}

output "app_user" {
  description = "Application user details"
  value = {
    name     = google_sql_user.app_user.name
    host     = google_sql_user.app_user.host
    type     = google_sql_user.app_user.type
    password = random_password.app_user_password.result
  }
  sensitive = true
}

# Connection Information
output "connection_info" {
  description = "Database connection information"
  value = {
    instance_name = google_sql_database_instance.main.name
    database_name = google_sql_database.main.name
    public_ip     = google_sql_database_instance.main.public_ip_address
    private_ip    = google_sql_database_instance.main.private_ip_address
    region        = var.region
    project_id    = var.project_id
  }
}

# Infrastructure Summary
output "infrastructure_summary" {
  description = "Summary of deployed database infrastructure"
  value = {
    project_id      = var.project_id
    project_name    = var.project_name
    environment     = var.environment
    region          = var.region
    zone            = var.zone
    instance_name   = google_sql_database_instance.main.name
    database_name   = google_sql_database.main.name
    deployment_type = "MySQL Database"
    application_name = var.application_name
  }
}

# Database Variables for Other Projects
output "database_variables" {
  description = "Database variables for other projects"
  value = {
    # Project Configuration
    gcp_project_id     = var.project_id
    gcp_project_name   = var.project_name
    gcp_region         = var.region
    gcp_zone           = var.zone
    
    # Database Configuration
    instance_name      = google_sql_database_instance.main.name
    database_name      = google_sql_database.main.name
    connection_name    = google_sql_database_instance.main.connection_name
    public_ip          = google_sql_database_instance.main.public_ip_address
    private_ip         = google_sql_database_instance.main.private_ip_address
    
    # User Configuration
    admin_user_name    = google_sql_user.admin.name
    app_user_name      = google_sql_user.app_user.name
    
    # Environment Configuration
    environment        = var.environment
    application_name   = var.application_name
  }
}

# Connection Strings
output "connection_strings" {
  description = "Database connection strings"
  value = {
    mysql_connection = "mysql://${google_sql_user.app_user.name}:${random_password.app_user_password.result}@${google_sql_database_instance.main.public_ip_address}:3306/${google_sql_database.main.name}"
    admin_connection = "mysql://${google_sql_user.admin.name}:${random_password.admin_password.result}@${google_sql_database_instance.main.public_ip_address}:3306/${google_sql_database.main.name}"
  }
  sensitive = true
}

# Environment Variables for Applications
output "environment_variables" {
  description = "Environment variables for application deployment"
  value = {
    DB_HOST           = google_sql_database_instance.main.public_ip_address
    DB_PORT           = "3306"
    DB_NAME           = google_sql_database.main.name
    DB_USER           = google_sql_user.app_user.name
    DB_PASSWORD       = random_password.app_user_password.result
    DB_INSTANCE_NAME  = google_sql_database_instance.main.name
    DB_CONNECTION_NAME = google_sql_database_instance.main.connection_name
    DB_REGION         = var.region
    DB_PROJECT_ID     = var.project_id
  }
  sensitive = true
}
