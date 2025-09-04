#!/usr/bin/env bash
# Setup script for CML2NetBox development environment

set -e

echo "🚀 Setting up CML2NetBox development environment..."

# Check if Python 3.8+ is available
python_version=$(python3 --version 2>&1 | awk '{print $2}' | cut -d. -f1,2)
required_version="3.8"

if [ "$(printf '%s\n' "$required_version" "$python_version" | sort -V | head -n1)" != "$required_version" ]; then
    echo "❌ Python 3.8 or higher is required. Found: $python_version"
    exit 1
fi

echo "✅ Python version check passed: $python_version"

# Create virtual environment if it doesn't exist
if [ ! -d ".venv" ]; then
    echo "📦 Creating virtual environment..."
    python3 -m venv .venv
fi

# Activate virtual environment
echo "🔄 Activating virtual environment..."
source .venv/bin/activate

# Upgrade pip
echo "⬆️  Upgrading pip..."
python -m pip install --upgrade pip

# Install the package in development mode
echo "📥 Installing CML2NetBox in development mode..."
pip install -e .

# Install development dependencies
echo "🛠️  Installing development dependencies..."
pip install -e .[dev]

echo ""
echo "🎉 Setup complete!"
echo ""
echo "To get started:"
echo "  1. Activate the virtual environment: source .venv/bin/activate"
echo "  2. Run the CLI: cml2netbox --help"
echo "  3. Run tests: pytest tests/"
echo ""
echo "Available commands:"
echo "  cml2netbox --help              # Show main help"
echo "  cml2netbox sync --help         # Show sync commands"
echo "  cml2netbox sync lab            # Sync lab topology"
echo "  cml2netbox sync device-types   # Sync device types"
