#!/bin/bash
set -euo pipefail

MDBOOK_VERSION="0.4.44"
MERMAID_VERSION="0.14.0"

echo "Installing mdBook v${MDBOOK_VERSION}..."
curl -sSL "https://github.com/rust-lang/mdBook/releases/download/v${MDBOOK_VERSION}/mdbook-v${MDBOOK_VERSION}-x86_64-unknown-linux-gnu.tar.gz" | tar -xz -C /usr/local/bin

echo "Installing mdbook-mermaid v${MERMAID_VERSION}..."
curl -sSL "https://github.com/badboy/mdbook-mermaid/releases/download/v${MERMAID_VERSION}/mdbook-mermaid-v${MERMAID_VERSION}-x86_64-unknown-linux-gnu.tar.gz" | tar -xz -C /usr/local/bin

echo "Building mdBook..."
mdbook build

echo "Build complete."
