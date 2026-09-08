#!/usr/bin/env bash
# Idempotent setup for the Google ML Crash Course exercises.
# Safe to run repeatedly: it only does work that is missing.
set -euo pipefail

# Resolve the repository root (parent of the .cursor directory).
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

# The default base image ships Python 3.12 but not the venv module, which is a
# stable OS-level dependency, so install it via apt when it is missing.
if ! dpkg -s python3.12-venv >/dev/null 2>&1; then
  sudo apt-get update -qq
  sudo apt-get install -y -qq python3.12-venv
fi

# Create the virtual environment once.
if [ ! -x .venv/bin/python ]; then
  python3 -m venv .venv
fi

# shellcheck disable=SC1091
source .venv/bin/activate

python -m pip install --upgrade pip wheel setuptools
pip install -r requirements.txt

# Register the Jupyter kernel inside the venv so the notebooks (whose metadata
# references the "python3" kernel) execute against these dependencies.
python -m ipykernel install --sys-prefix --name python3 --display-name "Python 3"

echo "Environment setup complete."
