# 🏗️ Infrastructure Blueprints

This folder contains visual representations and documentation of your GCP infrastructure.

## 📁 **Files in This Folder**

- **`infrastructure-diagram.md`** - Mermaid diagram of current infrastructure
- **`network-topology.md`** - Detailed network architecture
- **`security-architecture.md`** - Security controls and policies
- **`deployment-phases.md`** - Current phase and roadmap
- **`cost-breakdown.md`** - Infrastructure cost analysis

## 🔄 **Auto-Refresh Instructions**

### **After Any Infrastructure Changes:**

1. **Run the blueprint generator:**
   ```bash
   ./generate-blueprints.sh
   ```

2. **Or manually regenerate:**
   ```bash
   # Generate Terraform graph
   terraform graph | dot -Tsvg > blueprints/terraform-graph.svg
   
   # Update Mermaid diagrams
   # (Edit the .md files manually with updated information)
   ```

### **What Gets Updated:**

- ✅ **Infrastructure diagrams** - Reflect current Terraform state
- ✅ **Network topology** - Show current VPC/subnet configuration
- ✅ **Security architecture** - Display current security controls
- ✅ **Cost breakdown** - Updated cost estimates
- ✅ **Deployment status** - Current phase and next steps

## 🎯 **Current Status**

- **Phase**: 1 (Basic Infrastructure)
- **Status**: Ready for deployment
- **Next**: Phase 2 (VPC Controls & Network Security)

## 📊 **Blueprint Types**

1. **Mermaid Diagrams** - Version controlled, easy to update
2. **Terraform Graphs** - Auto-generated from code
3. **Network Topology** - Visual network architecture
4. **Security Controls** - Security feature mapping
5. **Cost Analysis** - Budget and cost breakdown

---

**🏗️ Keep your blueprints updated for better infrastructure visibility!**
