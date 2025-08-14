# ValueLadder Infrastructure - Root Configuration
# This file calls both the networking and database modules

# Networking Module
module "networking" {
  source = "./modules/networking"
  
  # Project Configuration
  project_id     = local.gcp_project_id
  project_name   = local.gcp_project_name
  environment    = local.environment
  region         = local.gcp_region
  zone           = local.gcp_zone
  application_name = local.application_name
  
  # Network Configuration
  vpc_name       = local.vpc_name
  vpc_cidr       = local.vpc_cidr
  subnet_cidr    = local.subnet_cidr
}

# Database Module
module "database" {
  source = "./modules/database"
  
  # Project Configuration
  project_id     = local.gcp_project_id
  project_name   = local.gcp_project_name
  environment    = local.environment
  region         = local.gcp_region
  zone           = local.gcp_zone
  application_name = local.application_name
  
  # Database Configuration
  database_name      = local.database.name
  database_version   = local.database.version
  database_tier      = local.database.tier
  database_charset   = local.database.charset
  database_collation = local.database.collation
  
  # Database Users
  root_user_name     = local.database.users.root.name
  root_user_host     = local.database.users.root.host
  root_user_password = local.database.users.root.password
  admin_user_name    = local.database.users.admin.name
  admin_user_host    = local.database.users.admin.host
  app_user_name      = local.database.users.app_user.name
  app_user_host      = local.database.users.app_user.host
  
  # Database Instance Settings
  availability_type = local.database.instance.availability_type
  disk_size         = local.database.instance.disk_size
  disk_type         = local.database.instance.disk_type
}
