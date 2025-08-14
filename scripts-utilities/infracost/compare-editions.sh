#!/bin/bash

# Edition Comparison Script
# This script compares costs between Standard and Enterprise editions

echo "⚖️  Comparing Standard vs Enterprise Editions..."
echo "================================================"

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

# Create comparison directory
COMPARISON_DIR="edition-comparison"
mkdir -p "$COMPARISON_DIR"

echo "📁 Creating comparison in: $COMPARISON_DIR/"
echo ""

# Generate current cost (Standard)
echo "📊 Generating Standard Edition costs..."
infracost breakdown --path . --format json --out-file "$COMPARISON_DIR/standard-edition.json"
echo "✅ Standard Edition: $COMPARISON_DIR/standard-edition.json"

# Create temporary Enterprise configuration
echo "🔄 Creating Enterprise Edition configuration..."
cp jamr-properties.tf "$COMPARISON_DIR/jamr-properties-enterprise.tf"

# Update the temporary file to Enterprise
sed -i 's/edition   = "STANDARD"/edition   = "ENTERPRISE"/' "$COMPARISON_DIR/jamr-properties-enterprise.tf"

# Generate Enterprise costs
echo "📊 Generating Enterprise Edition costs..."
cd "$COMPARISON_DIR"
infracost breakdown --path .. --format json --out-file enterprise-edition.json
cd ..

echo "✅ Enterprise Edition: $COMPARISON_DIR/enterprise-edition.json"

# Compare costs
echo ""
echo "💰 Cost Comparison Summary:"
echo "============================"

echo "📊 Standard Edition:"
infracost breakdown --path . --format table | grep -A 20 "PROJECT TOTAL"

echo ""
echo "📊 Enterprise Edition:"
cd "$COMPARISON_DIR"
infracost breakdown --path .. --format table | grep -A 20 "PROJECT TOTAL"
cd ..

echo ""
echo "🎯 Comparison Files:"
echo "===================="
echo "• Standard: $COMPARISON_DIR/standard-edition.json"
echo "• Enterprise: $COMPARISON_DIR/enterprise-edition.json"
echo "• Config: $COMPARISON_DIR/jamr-properties-enterprise.tf"
echo ""
echo "💡 Run './scripts-utilities/estimate-costs.sh' for current costs"
