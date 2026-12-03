#!/usr/bin/env bash
# Instala a skill /economizar-tokens no Claude Code (para todos os projetos).
# Uso: bash instalar.sh            -> ~/.claude/skills/economizar-tokens
#      bash instalar.sh --projeto  -> ./.claude/skills/economizar-tokens (só este projeto)
set -euo pipefail

ORIGEM="$(cd "$(dirname "$0")" && pwd)/skills/economizar-tokens"
if [[ "${1:-}" == "--projeto" ]]; then
  DESTINO="./.claude/skills/economizar-tokens"
else
  DESTINO="$HOME/.claude/skills/economizar-tokens"
fi

[[ -f "$ORIGEM/SKILL.md" ]] || { echo "❌ Não achei skills/economizar-tokens/SKILL.md. Rode a partir do repositório clonado."; exit 1; }

mkdir -p "$DESTINO"
cp "$ORIGEM/SKILL.md" "$DESTINO/SKILL.md"
echo "✅ Skill instalada em $DESTINO"
echo "   Abra o Claude Code no seu projeto e digite: /economizar-tokens"
