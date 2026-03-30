# Monitoramento - API (Django)

Projeto padronizado para **Python 3.12.x** com ambiente virtual em **`.venv`**.

## cPanel (deploy)

1. Crie a aplicação Python no cPanel usando **Python 3.12.x**.
2. Aponte a raiz para esta pasta (onde está `manage.py`).
3. Ative o venv da aplicação e execute:

```bash
pip install -r requirements.txt
python manage.py collectstatic --noinput
python manage.py migrate --noinput
python manage.py ensure_superuser
```

Ou rode tudo de uma vez:

```bash
chmod +x cpanel_deploy.sh && ./cpanel_deploy.sh
```

4. Configure no `.env`/Environment:
   - `SECRET_KEY`
   - `DEBUG=false`
   - `ALLOWED_HOSTS`
   - Banco PostgreSQL por uma das formas:
     - `DATABASE_URL` (recomendado), **ou**
     - `DB_NAME`, `DB_USER`, `DB_PASSWORD`, `DB_HOST`, `DB_PORT`
   - `CORS_ALLOWED_ORIGINS`
   - `CSRF_TRUSTED_ORIGINS`

> Observacao: se o seu cPanel nao oferecer PostgreSQL, este backend nao vai funcionar sem adaptar o banco.

## Superusuario automatico (opcional)

Para criar o primeiro admin sem prompt, defina:

- `BOOTSTRAP_SUPERUSER_USERNAME`
- `BOOTSTRAP_SUPERUSER_PASSWORD`
- `BOOTSTRAP_SUPERUSER_EMAIL` (opcional)

O comando `ensure_superuser` cria o usuario apenas se ainda nao existir usuario no banco.

## Desenvolvimento local (Windows/PowerShell)

```powershell
cd C:\Users\User\Documents\monitoramento_backend_api
.\.venv\Scripts\Activate.ps1
python --version
pip install -r requirements.txt
python manage.py migrate
python manage.py runserver
```

Interpretador recomendado no editor:
`C:\Users\User\Documents\monitoramento_backend_api\.venv\Scripts\python.exe`
