# 🛠️ Scripts & Utilities

This folder contains utility scripts for cost estimation, billing analysis, and infrastructure management.

## 📁 **Available Scripts**

### **1. Installation & Setup**
- **`README.md`** - This documentation file

### **2. Cost Estimation (Infracost)**
- **`infracost/install-infracost.sh`** - Installs Infracost for cost estimation
- **`infracost/estimate-costs.sh`** - Quick cost breakdown of your GCP infrastructure
- **`infracost/generate-cost-report.sh`** - Detailed cost reports in multiple formats (JSON, HTML, CSV)
- **`infracost/compare-editions.sh`** - Compare Standard vs Enterprise edition costs

### **3. GCP Management**
- **`infracost/check-gcp-billing.sh`** - Check current GCP billing and project information

### **4. Infrastructure Visualization**
- **`visualisations/`** - Infrastructure blueprints and diagrams
- **`visualisations/generate-blueprints.sh`** - Generate Terraform graphs and documentation
- **`visualisations/generate-visual-diagrams.sh`** - Convert Mermaid diagrams to images

### **5. Documentation**
- **`infracost/cost-optimization-tips.md`** - Comprehensive cost optimization guide

## 🚀 **Quick Start**

### **Step 1: Install Infracost**
```bash
./scripts-utilities/infracost/install-infracost.sh
```

### **Step 2: Check Current Costs**
```bash
./scripts-utilities/infracost/estimate-costs.sh
```

### **Step 3: Generate Detailed Reports**
```bash
./scripts-utilities/infracost/generate-cost-report.sh
```

## 📊 **What Each Script Does**

### **`install-infracost.sh`**
- Detects your operating system (Windows, macOS, Linux)
- Installs Infracost using the appropriate method
- Verifies installation success
- Provides next steps

### **`estimate-costs.sh`**
- Quick cost breakdown in table format
- Shows total monthly costs
- Identifies cost drivers
- Provides links to other utilities

### **`generate-cost-report.sh`**
- Creates `cost-reports/` directory
- Generates reports in multiple formats:
  - **JSON**: For API integration and automation
  - **HTML**: For viewing in browser with charts
  - **CSV**: For Excel/spreadsheet analysis
- Shows console summary

### **`compare-editions.sh`**
- Compares Standard vs Enterprise editions
- Creates temporary Enterprise configuration
- Generates cost comparison
- Saves results in `edition-comparison/` directory

### **`check-gcp-billing.sh`**
- Verifies gcloud authentication
- Shows project information
- Displays billing account details
- Lists Cloud SQL instances
- Provides billing dashboard links

### **`cost-optimization-tips.md`**
- Quick cost savings strategies
- GCP-specific optimization tips
- Monthly cost targets
- Regular review schedule

## 🎯 **Use Cases**

### **Infrastructure Visualization**
```bash
# Generate infrastructure blueprints
./scripts-utilities/visualisations/generate-blueprints.sh

# Convert Mermaid diagrams to images
./scripts-utilities/visualisations/generate-visual-diagrams.sh
```

### **Before Making Changes**
```bash
# Check current costs
./scripts-utilities/infracost/estimate-costs.sh

# Compare different configurations
./scripts-utilities/infracost/compare-editions.sh
```

### **Monthly Cost Review**
```bash
# Generate detailed reports
./scripts-utilities/infracost/generate-cost-report.sh

# Check GCP billing
./scripts-utilities/infracost/check-gcp-billing.sh
```

### **Cost Optimization**
```bash
# Review optimization tips
cat ./scripts-utilities/infracost/cost-optimization-tips.md

# Generate cost reports for analysis
./scripts-utilities/infracost/generate-cost-report.sh
```

## 📈 **Output Examples**

### **Cost Breakdown**
```
PROJECT: jamr-gcp-deployment-repo-develop
├── module.database
│   ├── google_sql_database_instance.main
│   │   └── $12.50/month (Standard Edition, Micro tier)
│   └── google_sql_database.main
│       └── $0.00/month (included)
├── module.networking
│   ├── google_compute_network.vpc
│   │   └── $0.00/month (free tier)
│   └── google_compute_subnetwork.*
│       └── $0.00/month (free tier)
└── PROJECT TOTAL: $12.50/month
```

### **Edition Comparison**
```
Standard Edition:  $12.50/month
Enterprise Edition: $25.00/month
Savings:          $12.50/month (50%)
```

## 🔧 **Requirements**

- **Terraform**: For infrastructure configuration
- **gcloud CLI**: For GCP management (optional)
- **Bash shell**: For script execution
- **Internet access**: For Infracost installation

## 🚨 **Important Notes**

- **Run scripts from project root** (where `main.tf` is located)
- **Install Infracost first** before running cost scripts
- **Authenticate with gcloud** for GCP billing scripts
- **Review generated reports** for accuracy

## 💡 **Tips**

1. **Start with installation**: `./scripts-utilities/infracost/install-infracost.sh`
2. **Use quick estimation**: `./scripts-utilities/infracost/estimate-costs.sh`
3. **Generate reports monthly**: `./scripts-utilities/infracost/generate-cost-report.sh`
4. **Compare before changes**: `./scripts-utilities/infracost/compare-editions.sh`
5. **Monitor GCP billing**: `./scripts-utilities/infracost/check-gcp-billing.sh`

## 🔗 **Related Links**

- **Infracost Documentation**: https://www.infracost.io/docs/
- **GCP Pricing Calculator**: https://cloud.google.com/products/calculator
- **GCP Billing Dashboard**: https://console.cloud.google.com/billing
- **Cost Optimization Guide**: `./scripts-utilities/infracost/cost-optimization-tips.md`

---

*Generated by: scripts-utilities/README.md*
