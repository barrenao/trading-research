#!/bin/bash
set -euo pipefail
export JUPYTER_TOKEN="$(python - <<'PY'
import secrets; print(secrets.token_urlsafe(48))
PY
)"
echo "$JUPYTER_TOKEN" > /home/jovyan/work/.jupyter_token
echo "Token escrito en /home/jovyan/work/.jupyter_token"
exec start-notebook.sh "$@"