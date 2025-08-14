# Database Module Variables

variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "project_name" {
  description = "GCP Project Name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
}

variable "zone" {
  description = "GCP Zone"
  type        = string
}

variable "application_name" {
  description = "Application name"
  type        = string
}



# Database Configuration
variable "database_name" {
  description = "Database name"
  type        = string
}

variable "database_version" {
  description = "Database version"
  type        = string
}

variable "database_edition" {
  description = "Cloud SQL edition (STANDARD, ENTERPRISE, ENTERPRISE_PLUS)"
  type        = string
  default     = "STANDARD"
}

variable "database_tier" {
  description = "Database machine tier"
  type        = string
}

variable "database_charset" {
  description = "Database charset"
  type        = string
}

variable "database_collation" {
  description = "Database collation"
  type        = string
}

# Database Users
variable "root_user_name" {
  description = "Root user name"
  type        = string
}

variable "root_user_host" {
  description = "Root user host restriction"
  type        = string
}

variable "root_user_password" {
  description = "Root user password"
  type        = string
  sensitive   = true
}

variable "admin_user_name" {
  description = "Admin user name"
  type        = string
}

variable "admin_user_host" {
  description = "Admin user host restriction"
  type        = string
}

variable "app_user_name" {
  description = "Application user name"
  type        = string
}

variable "app_user_host" {
  description = "Application user host restriction"
  type        = string
}

# Database Instance Settings
variable "availability_type" {
  description = "Database availability type"
  type        = string
}

variable "disk_size" {
  description = "Database disk size in GB"
  type        = number
}

variable "disk_type" {
  description = "Database disk type"
  type        = string
}
