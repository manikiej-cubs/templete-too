#!/usr/bin/env bash
#
# Local dev setup for a repository created from ml-template.
# (Repository rename is handled by the GitHub Action.)
#

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${repo_root}"

echo "Installing package (editable)..."
python -m pip install -e .

echo "Installing development requirements..."
python -m pip install -r requirements-dev.txt

echo "Installing pre-commit hooks..."
pre-commit install

echo "Done."