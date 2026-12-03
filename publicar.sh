#!/usr/bin/env bash
# Cria o repositório no GitHub, envia os arquivos e liga o GitHub Pages.
set -e
REPO="${1:-areas-figuras-planas}"
gh repo create "$REPO" --public --source=. --remote=origin --push
OWNER=$(gh api user -q .login)
gh api -X POST "repos/$OWNER/$REPO/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null
echo "Pronto! Em 1 ou 2 minutos o site estará em: https://$OWNER.github.io/$REPO/"
