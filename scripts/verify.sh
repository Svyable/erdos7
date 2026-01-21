#!/bin/bash

# Verification script for Erdős Problem #7 formalization

set -e

echo "Running verification for Erdős Problem #7..."

# Build first
./scripts/build.sh

# Run Lean verification
echo "Running Lean verification..."
lake exe erdos7

# Check for linter errors
echo "Checking for linter errors..."
if command -v lean &> /dev/null; then
    find Erdos7 -name "*.lean" -exec lean --lint {} \;
fi

echo "Verification completed successfully!"