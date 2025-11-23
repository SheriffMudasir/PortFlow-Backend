#!/usr/bin/env bash
# exit on error
set -o errexit

pip install -r portflow-agent/requirements.txt

cd portflow-agent
python manage.py collectstatic --no-input
python manage.py migrate
