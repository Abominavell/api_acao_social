#!/usr/bin/env bash
set -o errexit

pip install -r requirements.txt
python manage.py collectstatic --noinput
# Executa migracoes e bootstrap de admin no deploy
python manage.py migrate --noinput
python manage.py ensure_superuser
