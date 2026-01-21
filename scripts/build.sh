#!/bin/bash

# Build script for Erdős Problem #7 formalization

set -e

echo "Building Erdős Problem #7 formalization..."

# Ensure elan is available
if ! command -v elan &> /dev/null; then
    echo "Error: elan not found. Please install Lean 4 via https://github.com/leanprover/elan"
    exit 1
fi

# Update toolchain if needed
elan default leanprover/lean4:v4.24.0

# Build the project
lake build

echo "Build completed successfully!"