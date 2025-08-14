#!/bin/bash

# Quick Cost Estimation Script
# This script provides a quick cost breakdown of your GCP infrastructure

echo "💰 Quick GCP Cost Estimation..."
echo "================================"

# Check if Infracost is installed
if ! command -v infracost &> /dev/null; then
    echo "❌ Infracost not found. Please install it first:"
    echo "   ./scripts-utilities/install-infracost.sh"
    exit 1
fi

# Check if we're in the right directory
if [ ! -f "main.tf" ]; then
    echo "❌ main.tf not found. Please run this script from your Terraform project root."
    exit 1
fi

echo "📊 Generating cost breakdown..."
echo ""

# Generate cost breakdown
infracost breakdown --path . --format table

echo ""
echo "🎯 Cost Summary:"
echo "================="
echo "• Run './scripts-utilities/generate-cost-report.sh' for detailed reports"
echo "• Run './scripts-utilities/compare-editions.sh' to compare Standard vs Enterprise"
echo "• Check './scripts-utilities/cost-optimization-tips.md' for cost-saving ideas"
