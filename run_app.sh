#!/usr/bin/env bash
# One command to run the PawPal+ Veterinary Clinic website locally.
# Usage: bash run_app.sh   then open http://localhost:8501
set -e
cd "$(dirname "$0")"
[ -d .venv ] || python3 -m venv .venv
. .venv/bin/activate
pip install -q -r requirements.txt
echo "Starting the website at http://localhost:8501 (press Ctrl+C to stop)"
streamlit run app.py
