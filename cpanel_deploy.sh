#!/usr/bin/env bash
set -o errexit

# Deploy helper para cPanel/SSH:
# 1) instala dependencias
# 2) aplica migracoes
# 3) gera staticfiles
# 4) cria superusuario inicial (se BOOTSTRAP_* estiverem definidos)

pip install -r requirements.txt
python manage.py migrate --noinput
python manage.py collectstatic --noinput
python manage.py ensure_superuser
