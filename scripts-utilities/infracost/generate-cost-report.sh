#!/bin/bash

# Detailed Cost Report Generation Script
# This script generates comprehensive cost reports in multiple formats

echo "📊 Generating Detailed GCP Cost Reports..."
echo "=========================================="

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

# Create reports directory
REPORTS_DIR="cost-reports"
mkdir -p "$REPORTS_DIR"

echo "📁 Creating reports in: $REPORTS_DIR/"
echo ""

# Generate JSON report
echo "📋 Generating JSON report..."
infracost breakdown --path . --format json --out-file "$REPORTS_DIR/cost-breakdown.json"
echo "✅ JSON report: $REPORTS_DIR/cost-breakdown.json"

# Generate HTML report
echo "🌐 Generating HTML report..."
infracost breakdown --path . --format html --out-file "$REPORTS_DIR/cost-breakdown.html"
echo "✅ HTML report: $REPORTS_DIR/cost-breakdown.html"

# Generate CSV report
echo "📊 Generating CSV report..."
infracost breakdown --path . --format csv --out-file "$REPORTS_DIR/cost-breakdown.csv"
echo "✅ CSV report: $REPORTS_DIR/cost-breakdown.csv"

# Generate table format to console
echo ""
echo "📋 Console Summary:"
echo "==================="
infracost breakdown --path . --format table

echo ""
echo "🎯 Reports Generated:"
echo "====================="
echo "• JSON: $REPORTS_DIR/cost-breakdown.json (for API integration)"
echo "• HTML: $REPORTS_DIR/cost-breakdown.html (for viewing in browser)"
echo "• CSV: $REPORTS_DIR/cost-breakdown.csv (for Excel/spreadsheets)"
echo ""
echo "💡 Open $REPORTS_DIR/cost-breakdown.html in your browser for a detailed view!"
