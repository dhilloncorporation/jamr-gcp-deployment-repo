# 🏗️ Infrastructure Architecture Diagram

## 📊 **Current Infrastructure (Phase 1)**

```mermaid
graph TB
    subgraph "INTERNET"
        A[🌐 Internet Users]
        B[🏠 Your IP: 14.137.217.165]
    end
    
    subgraph "GCP PROJECT: storied-channel-467012-r6"
        subgraph "REGION: australia-southeast1"
            subgraph "VPC: jamr-websites-vpc-prod (10.0.0.0/16)"
                
                subgraph "WEB SUBNET (10.0.1.0/24)"
                    C[🌐 Web Servers]
                    D[🔒 Load Balancers]
                    E[🏷️ Tags: web-tier, http-server, https-server]
                end
                
                subgraph "APP SUBNET (10.0.2.0/24)"
                    F[⚙️ Application Servers]
                    G[🔌 API Services]
                    H[🏷️ Tags: app-tier]
                end
                
                subgraph "DB SUBNET (10.0.3.0/24)"
                    I[🗄️ Private Services]
                    J[🔐 Internal APIs]
                    K[🏷️ Tags: database-tier]
                end
                
                subgraph "MANAGED SERVICES"
                    L[🗄️ MySQL Cloud SQL]
                    M[🔑 Database Users: root, admin, app_user]
                    N[🌍 Public IP + VPC Access]
                end
                
                subgraph "SECURITY & IAM"
                    O[🔐 Service Account]
                    P[📝 Logging & Monitoring]
                    Q[🛡️ Firewall Rules]
                end
            end
        end
    end
    
    %% Connections
    A --> D
    B --> L
    C --> F
    F --> L
    O --> C
    O --> F
    O --> L
    
    %% Styling
    classDef internet fill:#e1f5fe
    classDef vpc fill:#f3e5f5
    classDef web fill:#e8f5e8
    classDef app fill:#fff3e0
    classDef db fill:#fce4ec
    classDef managed fill:#f1f8e9
    classDef security fill:#fff8e1
    
    class A,B internet
    class C,D,E web
    class F,G,H app
    class I,J,K db
    class L,M,N managed
    class O,P,Q security
```

## 🚀 **Phase 2 Enhancements (VPC Controls & Network Security)**

```mermaid
graph TB
    subgraph "INTERNET"
        A[🌐 Internet Users]
        B[🏠 Your IP: 14.137.217.165]
        C[🚫 Malicious Traffic]
    end
    
    subgraph "CLOUD ARMOR (WAF)"
        D[🛡️ DDoS Protection]
        E[🔒 OWASP Top 10 Rules]
        F[🌍 Geographic Restrictions]
    end
    
    subgraph "GCP PROJECT: storied-channel-467012-r6"
        subgraph "REGION: australia-southeast1"
            subgraph "VPC: jamr-websites-vpc-prod (10.0.0.0/16)"
                
                subgraph "VPC FLOW LOGS"
                    G[📊 Network Traffic Monitoring]
                    H[🔍 5-Second Aggregation]
                    I[📈 BigQuery Analytics]
                end
                
                subgraph "WEB SUBNET (10.0.1.0/24)"
                    J[🌐 Web Servers]
                    K[🔒 Enhanced Firewall]
                    L[🏷️ Tags: web-tier, http-server, https-server]
                end
                
                subgraph "APP SUBNET (10.0.2.0/24)"
                    M[⚙️ Application Servers]
                    N[🔌 API Services]
                    O[🏷️ Tags: app-tier]
                end
                
                subgraph "DB SUBNET (10.0.3.0/24)"
                    P[🗄️ Private Services]
                    Q[🔐 Internal APIs]
                    R[🏷️ Tags: database-tier]
                end
                
                subgraph "MANAGED SERVICES"
                    S[🗄️ MySQL Cloud SQL]
                    T[🔑 Database Users: root, admin, app_user]
                    U[🌍 Public IP + VPC Access]
                end
                
                subgraph "ENHANCED SECURITY"
                    V[🔐 Service Account]
                    W[📝 Centralized Logging]
                    X[🛡️ Advanced Firewall Rules]
                    Y[🚨 Threat Detection]
                end
            end
        end
    end
    
    %% Connections
    A --> D
    B --> D
    C --> D
    D --> J
    D --> M
    G --> H
    H --> I
    J --> M
    M --> S
    V --> J
    V --> M
    V --> S
    
    %% Styling
    classDef internet fill:#e1f5fe
    classDef armor fill:#ffebee
    classDef vpc fill:#f3e5f5
    classDef flowlogs fill:#e0f2f1
    classDef web fill:#e8f5e8
    classDef app fill:#fff3e0
    classDef db fill:#fce4ec
    classDef managed fill:#f1f8e9
    classDef security fill:#fff8e1
    
    class A,B,C internet
    class D,E,F armor
    class G,H,I flowlogs
    class J,K,L web
    class M,N,O app
    class P,Q,R db
    class S,T,U managed
    class V,W,X,Y security
```

## 📋 **Phase 2 Features Added**

### **🛡️ Cloud Armor (WAF)**
- DDoS protection
- OWASP Top 10 security rules
- Geographic access controls

### **📊 VPC Flow Logs**
- Real-time network traffic monitoring
- 5-second aggregation intervals
- BigQuery analytics integration

### **🔒 Enhanced Firewall**
- Application layer (L7) filtering
- Threat intelligence integration
- Rate limiting and DDoS protection

### **🚨 Security Monitoring**
- Centralized logging
- Threat detection
- Security analytics

## 💰 **Cost Impact**

- **Phase 1 (Current)**: $8-12/month
- **Phase 2 (VPC Controls)**: +$5-25/month
- **Total Phase 2**: $13-37/month

---

**🏗️ Phase 2 transforms your infrastructure from basic to enterprise-grade security!**
