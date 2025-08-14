#!/bin/bash

# Generate Visual Diagrams from Mermaid
# This script converts Mermaid diagrams to actual PNG/SVG images

set -e

echo "🎨 Generating Visual Diagrams from Mermaid..."

# Check if mermaid-cli is installed
if ! command -v mmdc &> /dev/null; then
    echo "❌ Mermaid CLI (mmdc) not found!"
    echo "📦 Install with: npm install -g @mermaid-js/mermaid-cli"
    echo "   Or: npm install -g mermaid-cli"
    exit 1
fi

# Create images directory
mkdir -p images

# Extract and render Mermaid diagrams from markdown files
echo "🔍 Processing markdown files for Mermaid diagrams..."

# Process each markdown file
for md_file in *.md; do
    if [[ -f "$md_file" ]]; then
        echo "📄 Processing: $md_file"
        
        # Extract Mermaid code blocks and generate images
        awk '/```mermaid/,/```/' "$md_file" | \
        sed '/```mermaid/d' | \
        sed '/```/d' | \
        while IFS= read -r line; do
            if [[ -n "$line" ]]; then
                # Generate a unique filename
                timestamp=$(date +%s)
                filename="images/$(basename "$md_file" .md)_${timestamp}.png"
                
                echo "   🎨 Generating: $filename"
                echo "$line" | mmdc -i - -o "$filename" -b transparent
            fi
        done
    fi
done

# Also try to generate Terraform graph if dot is available
if command -v dot &> /dev/null; then
    echo "🌐 Generating Terraform infrastructure graph..."
    cd ..
    terraform graph | dot -Tsvg > visualisations/terraform-graph.svg
    echo "✅ Terraform graph saved as: terraform-graph.svg"
    cd visualisations
else
    echo "⚠️  Graphviz (dot) not found. Install for Terraform graph generation."
fi

echo "🎉 Visual diagram generation complete!"
echo "📁 Check the 'images/' folder for generated PNG files"
echo "🌐 Check for 'terraform-graph.svg' if Graphviz was available"

