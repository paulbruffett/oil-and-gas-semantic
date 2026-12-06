#!/usr/bin/env bash
# Launch JupyterLab on the primer notebook.
#
#   notebooks/lab.sh
#
# Exports each runtime's settings from ~/.config/oag (chmod 600; names and sources in .env.example) in
# this shell only, for the cloud sections. A missing file is skipped, and so is the section that needs it.
# GraphDB is separate: knowledge/graphdb/graphdb.sh up.
set -euo pipefail

cd "$(dirname "$0")/.."
set -a
for env in anthropic foundry fabric; do
  if [[ -f "$HOME/.config/oag/$env.env" ]]; then source "$HOME/.config/oag/$env.env"; fi
done
set +a
exec uv run --with jupyterlab --with pandas --with "snowflake-connector-python[pandas]" \
  --with-requirements platforms/fabric/requirements.txt \
  jupyter lab notebooks/primer.ipynb
