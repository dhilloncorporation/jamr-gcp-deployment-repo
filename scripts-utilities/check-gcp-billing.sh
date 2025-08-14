#!/bin/bash

# GCP Billing Check Script
# This script checks current GCP billing and costs

echo "💳 Checking GCP Billing and Costs..."
echo "====================================="

# Check if gcloud is installed and authenticated
if ! command -v gcloud &> /dev/null; then
    echo "❌ gcloud CLI not found. Please install Google Cloud SDK first."
    exit 1
fi

# Check authentication
if ! gcloud auth list --filter=status:ACTIVE --format="value(account)" | grep -q .; then
    echo "❌ Not authenticated with gcloud. Please run: gcloud auth login"
    exit 1
fi

echo "✅ gcloud authenticated: $(gcloud config get-value account)"
echo ""

# Get project info
PROJECT_ID=$(gcloud config get-value project)
PROJECT_NAME=$(gcloud projects describe $PROJECT_ID --format="value(name)")

echo "🏗️  Project Information:"
echo "========================"
echo "• Project ID: $PROJECT_ID"
echo "• Project Name: $PROJECT_NAME"
echo ""

# Check billing account
echo "💳 Billing Information:"
echo "======================="
BILLING_ACCOUNT=$(gcloud billing projects describe $PROJECT_ID --format="value(billingAccountName)")
if [ -n "$BILLING_ACCOUNT" ]; then
    echo "• Billing Account: $BILLING_ACCOUNT"
    
    # Get billing account details
    BILLING_ID=$(echo $BILLING_ACCOUNT | sed 's/.*\///')
    gcloud billing accounts describe $BILLING_ID --format="value(displayName,open)"
else
    echo "❌ No billing account linked to this project"
    exit 1
fi

echo ""

# Check Cloud SQL instances and costs
echo "🗄️  Cloud SQL Instances:"
echo "========================"
gcloud sql instances list --format="table(name,region,databaseVersion,settings.tier,settings.edition,state,createTime)" 2>/dev/null || echo "No Cloud SQL instances found"

echo ""

# Check current costs (if billing export is enabled)
echo "💰 Cost Information:"
echo "==================="
echo "• Check detailed costs at: https://console.cloud.google.com/billing/$BILLING_ID/projects/$PROJECT_ID"
echo "• Run './scripts-utilities/estimate-costs.sh' for Infracost cost estimation"
echo "• Run './scripts-utilities/generate-cost-report.sh' for detailed reports"

echo ""
echo "🎯 Quick Actions:"
echo "================="
echo "1. View billing dashboard: https://console.cloud.google.com/billing"
echo "2. Check Cloud SQL pricing: https://cloud.google.com/sql/pricing"
echo "3. Monitor costs: https://console.cloud.google.com/billing/$BILLING_ID/projects/$PROJECT_ID"
