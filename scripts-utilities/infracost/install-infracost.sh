cd #!/bin/bash

# Infracost Installation Script
# This script installs Infracost for cost estimation

echo "🚀 Installing Infracost for GCP Cost Estimation..."

# Detect operating system
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "📦 Linux detected - Installing via curl..."
    curl -fsSL https://raw.githubusercontent.com/infracost/infracost/master/scripts/install.sh | sh
elif [[ "$OSTYPE" == "darwin"* ]]; then
    echo "🍎 macOS detected - Installing via Homebrew..."
    if command -v brew &> /dev/null; then
        brew install infracost
    else
        echo "❌ Homebrew not found. Please install Homebrew first:"
        echo "   /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
        exit 1
    fi
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]]; then
    echo "🪟 Windows detected - Installing via winget..."
    if command -v winget &> /dev/null; then
        winget install Infracost.Infracost
    else
        echo "❌ winget not found. Please install winget or download manually from:"
        echo "   https://github.com/infracost/infracost/releases"
        exit 1
    fi
else
    echo "❓ Unknown OS. Please install manually from:"
    echo "   https://github.com/infracost/infracost/releases"
    exit 1
fi

# Verify installation
if command -v infracost &> /dev/null; then
    echo "✅ Infracost installed successfully!"
    echo "📊 Version: $(infracost --version)"
    echo ""
    echo "🎯 Next steps:"
    echo "   1. Run: ./scripts-utilities/estimate-costs.sh"
    echo "   2. Run: ./scripts-utilities/generate-cost-report.sh"
else
    echo "❌ Installation failed. Please install manually."
    exit 1
fi
