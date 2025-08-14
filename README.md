# 🏗️ JAMR GCP Infrastructure

This repository contains the infrastructure as code (IaC) for JAMR Websites deployment on Google Cloud Platform.

## 📁 **Project Structure**

```
jamr-gcp-deployment-repo-develop/
├── 📁 terraform/                    # Terraform configuration files
│   ├── main.tf                     # Main infrastructure configuration
│   ├── provider.tf                 # GCP provider configuration
│   ├── outputs.tf                  # Infrastructure outputs
│   ├── jamr-properties.tf         # Centralized configuration
│   └── 📁 modules/                 # Terraform modules
│       ├── networking/             # VPC, subnets, firewall rules
│       └── database/               # Cloud SQL configuration
├── 📁 plans/                       # Terraform plan files
│   ├── infrastructure-plan.tfplan  # Full infrastructure plan
│   ├── database-plan.tfplan        # Database-specific plan
│   └── networking-plan.tfplan      # Networking-specific plan
├── 📁 documentation/               # Project documentation
│   ├── README.md                   # Detailed project documentation
│   ├── TODO.md                     # Current tasks and issues
│   └── TODO-EnterpriseGradeHardening.md  # Enterprise features roadmap
├── 📁 scripts-utilities/           # Utility scripts and tools
│   ├── 📁 infracost/               # Cost estimation tools
│   └── 📁 visualisations/          # Infrastructure diagrams
├── deploy.sh                       # Main deployment script
├── .terraform/                     # Terraform state and plugins
├── terraform.tfstate              # Current infrastructure state
└── terraform.tfstate.backup       # State backup
```

## 🚀 **Quick Start**

### **1. Deploy Infrastructure**
```bash
# Deploy everything
./deploy.sh apply

# Deploy only networking
./deploy.sh networking

# Deploy only database
./deploy.sh database
```

### **2. Check Costs**
```bash
# Install cost estimation tools
./scripts-utilities/infracost/install-infracost.sh

# Estimate costs
./scripts-utilities/infracost/estimate-costs.sh
```

### **3. Generate Visualizations**
```bash
# Generate infrastructure blueprints
./scripts-utilities/visualisations/generate-blueprints.sh
```

## 🎯 **What This Deploys**

### **Networking Infrastructure**
- **VPC**: Custom network with 3-tier architecture
- **Subnets**: Web (public), App (controlled), DB (private)
- **Firewall Rules**: Secure access controls
- **Service Account**: For application deployment

### **Database Infrastructure**
- **Cloud SQL**: MySQL 8.0 instance
- **Edition**: Standard (cost-optimized)
- **Tier**: Micro (minimal cost)
- **Backup**: Automated with point-in-time recovery

## 💰 **Cost Optimization**

- **Standard Edition** Cloud SQL (vs Enterprise)
- **Micro tier** database instance
- **Efficient network design** with proper subnetting
- **Automated cost monitoring** with Infracost

## 🔧 **Prerequisites**

- **Terraform** (latest version)
- **Google Cloud SDK** (gcloud CLI)
- **Bash shell** (for scripts)
- **GCP Project** with billing enabled

## 📚 **Documentation**

- **Detailed Guide**: `./documentation/README.md`
- **Current Tasks**: `./documentation/TODO.md`
- **Enterprise Roadmap**: `./documentation/TODO-EnterpriseGradeHardening.md`
- **Cost Tips**: `./scripts-utilities/infracost/cost-optimization-tips.md`

## 🛠️ **Scripts & Utilities**

- **Deployment**: `./deploy.sh` - Main deployment script
- **Cost Analysis**: `./scripts-utilities/infracost/` - Cost estimation tools
- **Visualization**: `./scripts-utilities/visualisations/` - Infrastructure diagrams

## 🔒 **Security Features**

- **Private database** in isolated subnet
- **IP-restricted access** (your home IP authorized)
- **Service account** with minimal required permissions
- **Firewall rules** for controlled network access

## 📊 **Monitoring & Maintenance**

- **Cost tracking** with Infracost
- **Backup monitoring** (automated daily)
- **Network flow logs** enabled
- **Regular cost reviews** recommended

## 🤝 **Contributing**

1. **Review current tasks** in `./documentation/TODO.md`
2. **Check enterprise roadmap** in `./documentation/TODO-EnterpriseGradeHardening.md`
3. **Test changes** with `./deploy.sh plan`
4. **Update documentation** as needed

## 📞 **Support**

- **Infrastructure Issues**: Check Terraform state and logs
- **Cost Questions**: Use Infracost tools in `./scripts-utilities/infracost/`
- **Documentation**: Review files in `./documentation/`

---

*Last updated: $(Get-Date)*
*Infrastructure Status: Deployed and Running*
