#!/bin/bash

# 🏗️ Infrastructure Blueprint Generator
# This script automatically generates and updates infrastructure blueprints

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_header() {
    echo -e "${BLUE}================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}================================${NC}"
}

# Function to check prerequisites
check_prerequisites() {
    print_header "Checking Prerequisites"
    
    # Check if Terraform is available
    if ! command -v terraform &> /dev/null; then
        print_status "Terraform not found. Skipping Terraform graph generation."
        return 1
    fi
    
    # Check if dot (Graphviz) is available
    if ! command -v dot &> /dev/null; then
        print_status "Graphviz (dot) not found. Install for SVG graph generation."
        print_status "Install: brew install graphviz (macOS) or apt-get install graphviz (Ubuntu)"
        return 1
    fi
    
    return 0
}

# Function to generate Terraform graph
generate_terraform_graph() {
    print_header "Generating Terraform Graph"
    
    if [ -f "main.tf" ]; then
        print_status "Generating Terraform infrastructure graph..."
        terraform graph | dot -Tsvg > blueprints/terraform-graph.svg
        print_status "✅ Terraform graph saved to: blueprints/terraform-graph.svg"
    else
        print_status "No main.tf found. Skipping Terraform graph generation."
    fi
}

# Function to update deployment status
update_deployment_status() {
    print_header "Updating Deployment Status"
    
    # Get current date
    CURRENT_DATE=$(date '+%Y-%m-%d %H:%M:%S')
    
    # Create deployment status file
    cat > deployment-status.md << EOF
# 🚀 Deployment Status

**Last Updated**: $CURRENT_DATE

## 📊 **Current Phase**

- **Phase**: 1 (Basic Infrastructure)
- **Status**: Ready for deployment
- **Next**: Phase 2 (VPC Controls & Network Security)

## ✅ **Completed Items**

- [x] **Root Password Security** - Secure password configured
- [x] **Database User Host Configuration** - Secure with authorized networks
- [x] **IP Address Management** - Home IP verified and configured
- [x] **Environment Configuration** - Production ready
- [x] **GCP Authentication** - Authenticated and project access verified

## 🔄 **Pending Items**

- [ ] **Terraform Setup** - Verify installation and version
- [ ] **Deploy Phase 1** - Basic infrastructure deployment
- [ ] **Test Database Access** - Verify connectivity from home IP
- [ ] **Security Review** - Confirm IP restrictions and firewall rules

## 🎯 **Next Steps**

1. **Deploy Phase 1** infrastructure
2. **Test all connections** and security
3. **Plan Phase 2** implementation
4. **Implement VPC controls** and enhanced security

## 📁 **Infrastructure Files**

- **Main Configuration**: \`main.tf\`
- **Properties**: \`jamr-properties.tf\`
- **Networking Module**: \`modules/networking/\`
- **Database Module**: \`modules/database/\`
- **Provider**: \`provider.tf\`

---

**🏗️ Infrastructure ready for Phase 1 deployment!**
EOF

    print_status "✅ Deployment status updated: blueprints/deployment-status.md"
}

# Function to generate cost analysis
generate_cost_analysis() {
    print_header "Generating Cost Analysis"
    
    cat > blueprints/cost-breakdown.md << EOF
# 💰 Infrastructure Cost Analysis

**Last Updated**: $(date '+%Y-%m-%d %H:%M:%S')

## 📊 **Phase-by-Phase Cost Breakdown**

| Phase | Monthly Cost | Features | Status |
|-------|--------------|----------|---------|
| **Phase 1** | $8-12 | Basic infrastructure | 🚀 Ready |
| **Phase 2** | +$5-25 | VPC controls, monitoring | 📋 Planned |
| **Phase 3** | +$5-10 | Bastion host, security | 📋 Planned |
| **Phase 4** | +$20-40 | KMS, Secret Manager | 📋 Planned |
| **Phase 5** | +$30-60 | VPN, Load Balancer, CDN | 📋 Planned |

## 💵 **Total Cost Projections**

- **Phase 1 (Current)**: $8-12/month
- **Phase 2 (VPC Controls)**: $13-37/month
- **Phase 3 (Bastion)**: $18-47/month
- **Phase 4 (Security)**: $38-87/month
- **Phase 5 (Enterprise)**: $68-147/month

## 🎯 **Phase 2 Cost Details**

### **VPC Flow Logs & Monitoring**
- **VPC Flow Logs**: $5-15/month (based on traffic volume)
- **BigQuery Export**: $0/month (included)
- **Log Retention**: $0/month (standard included)

### **Network Security & Firewall**
- **Network Security Groups**: $0/month (included with VPC)
- **Enhanced Firewall**: $0/month (included)
- **Threat Intelligence**: $0/month (basic included)

### **Cloud Armor (WAF)**
- **DDoS Protection**: $10-20/month
- **OWASP Top 10 Rules**: $0/month (included)
- **Geographic Restrictions**: $0/month (included)

## 💡 **Cost Optimization Tips**

### **Phase 2 Optimization**
- **Flow Logs**: Reduce sampling rate to 50% (saves 50% cost)
- **Retention**: Limit to 30 days instead of 90
- **Cloud Armor**: Start with basic protection, add features as needed

### **Overall Optimization**
- **Start with Phase 1**: Validate basic infrastructure
- **Gradual Enhancement**: Add features incrementally
- **Monitor Usage**: Track actual costs vs. estimates
- **Right-size Resources**: Adjust based on actual usage

## 📈 **ROI Analysis**

### **Phase 2 Benefits**
- **Security**: Enterprise-grade network protection
- **Visibility**: Complete network traffic monitoring
- **Compliance**: Enhanced security controls
- **Scalability**: Foundation for advanced features

### **Cost Justification**
- **Security Value**: Prevents costly security incidents
- **Operational Efficiency**: Better monitoring and troubleshooting
- **Compliance**: Meets enterprise security requirements
- **Future Ready**: Enables advanced infrastructure features

---

**💰 Phase 2 provides maximum security value for minimal additional cost!**
EOF

    print_status "✅ Cost analysis generated: blueprints/cost-breakdown.md"
}

# Function to create blueprint index
create_blueprint_index() {
    print_header "Creating Blueprint Index"
    
    cat > blueprints/index.md << EOF
# 🏗️ Infrastructure Blueprints Index

**Last Updated**: $(date '+%Y-%m-%d %H:%M:%S')

## 📁 **Available Blueprints**

### **🏗️ Architecture & Design**
- **[Infrastructure Diagram](infrastructure-diagram.md)** - Complete infrastructure overview
- **[Network Topology](network-topology.md)** - Network architecture and flow
- **[Security Architecture](security-architecture.md)** - Security controls and policies

### **📊 **Status & Progress**
- **[Deployment Status](deployment-status.md)** - Current phase and progress
- **[Cost Breakdown](cost-breakdown.md)** - Detailed cost analysis
- **[Deployment Phases](deployment-phases.md)** - Phase roadmap and timeline

### **🔧 **Technical Details**
- **[Terraform Graph](terraform-graph.svg)** - Auto-generated infrastructure graph
- **[Configuration Files](../)** - All Terraform configuration files

## 🔄 **Auto-Refresh Instructions**

### **After Infrastructure Changes:**
1. **Run blueprint generator:**
   \`\`\`bash
   ./generate-blueprints.sh
   \`\`\`

2. **Manual update (if needed):**
   \`\`\`bash
   # Update specific blueprints
   # Edit the .md files with new information
   \`\`\`

### **What Gets Updated:**
- ✅ **Terraform Graph** - Auto-generated from code
- ✅ **Deployment Status** - Current progress
- ✅ **Cost Analysis** - Updated estimates
- ✅ **Timestamps** - Last update information

## 🎯 **Current Status**

- **Phase**: 1 (Basic Infrastructure)
- **Status**: Ready for deployment
- **Next**: Phase 2 (VPC Controls & Network Security)
- **Cost**: $8-12/month (Phase 1)

## 📋 **Quick Links**

- **[Main TODO](../TODO.md)** - Deployment checklist
- **[Enterprise Roadmap](../TODO-EnterpriseGradeHardening.md)** - Future enhancements
- **[Terraform Files](../)** - Infrastructure code
- **[Deployment Script](../deploy.sh)** - Deployment automation

---

**🏗️ Keep your blueprints updated for better infrastructure visibility!**
EOF

    print_status "✅ Blueprint index created: blueprints/index.md"
}

# Main function
main() {
    print_header "Infrastructure Blueprint Generator"
    
    # Create blueprints directory if it doesn't exist
    mkdir -p blueprints
    
    # Check prerequisites
    check_prerequisites
    
    # Generate blueprints
    generate_terraform_graph
    update_deployment_status
    generate_cost_analysis
    create_blueprint_index
    
    print_header "Blueprint Generation Complete!"
    print_status "📁 Blueprints saved to: blueprints/"
    print_status "🔄 Run this script after any infrastructure changes"
    print_status "📊 View blueprints in: blueprints/index.md"
}

# Run main function
main "$@"
