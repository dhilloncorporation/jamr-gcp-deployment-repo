# ValueLadder Infrastructure Blueprint

A clean, modular GCP infrastructure blueprint that provides networking and database infrastructure for deploying various applications (WordPress, Spring Boot, etc.).

## 🏗️ What This Blueprint Provides

✅ **Networking Infrastructure**: VPC, subnets, firewalls, and IAM  
✅ **Database Infrastructure**: MySQL Cloud SQL instance with users  
✅ **Modular Design**: Clean separation of concerns  
✅ **Single Configuration**: All properties defined in one place  
✅ **Easy Deployment**: Deploy everything or components individually  

## 📁 Project Structure

```
gcp-deployment-repo/
├── jamr-properties.tf              # 🎯 Root properties (shared by all modules)
├── main.tf                         # 🚀 Root configuration (calls both modules)
├── outputs.tf                      # 📊 Root outputs (combines module outputs)
├── provider.tf                     # ☁️ GCP provider configuration
├── deploy.sh                       # 🛠️ Deployment script
├── properties-example.tf           # 📝 Example for other projects
└── modules/
    ├── networking/                 # 🌐 Networking module
    │   ├── variables.tf           # Receives properties as variables
    │   ├── main.tf                # VPC, subnet, firewall, IAM
    │   └── outputs.tf             # Network outputs
    └── database/                   # 🗄️ Database module
        ├── variables.tf           # Receives properties as variables
        ├── main.tf                # Cloud SQL instance, database, users
        └── outputs.tf             # Database outputs
```

## 🚀 Quick Start

### 1. **Check Prerequisites**
```bash
./deploy.sh check
```

### 2. **Initialize Terraform**
```bash
./deploy.sh init
```

### 3. **Plan Deployment**
```bash
./deploy.sh plan
```

### 4. **Deploy Infrastructure**
```bash
./deploy.sh apply
```

## 🎯 Deployment Options

### **Deploy Everything**
```bash
./deploy.sh apply  # Deploys networking + database
```

### **Deploy Selectively**
```bash
./deploy.sh networking  # Only networking infrastructure
./deploy.sh database    # Only database infrastructure
```

### **View Outputs**
```bash
./deploy.sh show  # Shows all infrastructure details
```

### **Destroy Infrastructure**
```bash
./deploy.sh destroy  # Removes all resources
```

## ⚙️ Configuration

All infrastructure properties are configured in `jamr-properties.tf`:

```hcl
locals {
  # GCP Project Configuration
  gcp_project_id     = "storied-channel-467012-r6"
  gcp_project_name   = "JAMR Websites"
  gcp_region         = "us-central1"
  gcp_zone           = "us-central1-a"
  
  # Environment Configuration
  environment        = "prod"
  application_name   = "jamr-websites"
  domain_name        = "jamrwebsites.com"
  
  # Database Configuration
  database = {
    name      = "jamr_websites_db"
    version   = "MYSQL_8_0"
    tier      = "db-f1-micro"
    # ... more configuration
  }
}
```

## 🌐 What Gets Deployed

### **Networking Module**
- Custom VPC with flow logs
- Private subnet with monitoring
- Firewall rules for HTTP/HTTPS
- Internal communication rules
- Health check rules
- Service account with IAM roles

### **Database Module**
- MySQL 8.0 Cloud SQL instance
- Database with UTF8MB4 charset
- Admin and application users
- Secure password generation
- Backup and maintenance configuration
- Cost-optimized settings

## 🔧 Using This Blueprint

### **For Applications**
The blueprint provides outputs that applications can use:
- Network configuration (VPC, subnet, CIDR)
- Database connection details
- Service account information
- Environment variables

### **For Other Projects**
Copy `properties-example.tf` and modify for your needs, or reference this infrastructure through Terraform remote state.

## 💰 Cost Optimization

- **Networking**: Minimal cost (~$5-10/month)
- **Database**: Smallest tier (`db-f1-micro`) for development
- **Auto-scaling**: Database storage auto-resizes as needed
- **Backup retention**: 7 days (configurable)

## 🛡️ Security Features

- **SSL Required**: All database connections encrypted
- **Private Network**: VPC isolation
- **Minimal IAM**: Service account has only necessary permissions
- **Firewall Rules**: Restrictive by default
- **Secure Passwords**: Automatically generated

## 📚 Next Steps

After deploying this blueprint:

1. **Use the outputs** in your application deployments
2. **Connect applications** to the VPC and database
3. **Monitor resources** using the service account
4. **Scale as needed** by modifying the properties

## 🆘 Getting Help

- **Check prerequisites**: `./deploy.sh check`
- **View help**: `./deploy.sh help`
- **Review plan**: `./deploy.sh plan`
- **Show outputs**: `./deploy.sh show`

---

**Note**: This blueprint provides the infrastructure foundation. Application deployment code should be in separate repositories.
