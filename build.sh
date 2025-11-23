#!/usr/bin/env bash
# exit on error
set -o errexit

pip install -r portflow-agent/requirements.txt

cd portflow-agent

# Create staticfiles directory if it doesn't exist
mkdir -p staticfiles

python manage.py collectstatic --no-input
python manage.py migrate
