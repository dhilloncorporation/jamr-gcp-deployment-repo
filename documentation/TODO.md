# 🚨 Infrastructure Deployment TODO

## ⚠️ **CRITICAL - Must Fix Before Deployment**

### **1. Root Password Security**

## 🔧 **Configuration Updates Needed**

### **3. IP Address Management**
- [ ] **Verify home IP address**: `14.137.217.165`
  - Confirm this is your current home IP
  - Note: Dynamic IPs may change over time
  - Location: `modules/database/main.tf` line 69

### **4. Environment Configuration**
- [x] **Environment settings configured**
  - Environment: `prod` (ready for production deployment)
  - Application name: `jamr-websites`
  - Region: `australia-southeast1` (confirmed)

## 🚀 **Pre-Deployment Checklist**

### **5. GCP Authentication**
- [ ] **Verify GCP authentication**
  - Run: `gcloud auth list`
  - Ensure you're logged in with correct account
  - Verify project access: `storied-channel-467012-r6`

### **6. Terraform Setup**
- [ ] **Install Terraform** (if not already installed)
- [ ] **Verify Terraform version**: `terraform version`
- [ ] **Check prerequisites**: `./deploy.sh check`

### **7. Cost Considerations**
- [ ] **Review database tier**: `db-f1-micro` (smallest/cheapest)
- [ ] **Review disk size**: 10GB (auto-resize enabled)
- [ ] **Review backup retention**: 7 days

## 📋 **Post-Deployment Tasks**

### **8. Database Access**
- [ ] **Test database connection** from home IP
- [ ] **Test database connection** from VPC
- [ ] **Verify user permissions** work correctly

### **9. Security Review**
- [ ] **Confirm IP restrictions** are working
- [ ] **Verify firewall rules** are applied
- [ ] **Check service account permissions**

## 🔍 **Files to Review**

- `jamr-properties.tf` - Main configuration
- `modules/database/main.tf` - Database IP restrictions
- `main.tf` - Root module configuration
- `provider.tf` - GCP provider settings

## 📞 **Support**

If you need help with any of these items:
1. **Check prerequisites**: `./deploy.sh check`
2. **Review deployment plan**: `./deploy.sh plan`
3. **Get help**: `./deploy.sh help`

---

**⚠️ IMPORTANT**: Do not deploy until the critical security issues are resolved!
