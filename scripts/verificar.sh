#!/usr/bin/env bash
# Kit de economia de tokens: diagnóstico. Só lê; não instala nem altera nada.
# Uso: bash scripts/verificar.sh

ok()   { printf '  [OK]    %s\n' "$1"; }
falta(){ printf '  [FALTA] %s\n' "$1"; }
aviso(){ printf '  [AVISO] %s\n' "$1"; }
tem()  { command -v "$1" >/dev/null 2>&1; }
versao(){ "$@" 2>/dev/null | head -n1; }

PLUGINS="$HOME/.claude/plugins"
plugin(){ [ -d "$PLUGINS" ] && grep -rqil "$1" "$PLUGINS" --include='*.json' 2>/dev/null; }

echo "== Base"
echo "  Sistema: $(uname -s 2>/dev/null)"
tem node    && ok "Node $(versao node --version)"       || falta "Node.js (claude-mem precisa de 20.19+ ou 22.12+)"
tem python3 && ok "$(versao python3 --version)"          || falta "Python (Headroom 3.11+, SkillSpector 3.12/3.13)"
tem uv      && ok "uv $(versao uv --version)"            || aviso "uv não encontrado (opcional, facilita Headroom e SkillSpector)"
tem claude  && ok "Claude Code $(versao claude --version)" || aviso "Claude Code não encontrado no PATH"

echo "== Ferramentas"
tem npx && ok "ccusage: roda com npx (nada a instalar)" || falta "ccusage: precisa do npx (Node.js)"

if tem rtk; then
  if rtk gain >/dev/null 2>&1; then ok "RTK $(versao rtk --version)"
  else aviso "existe um 'rtk', mas 'rtk gain' falhou: provavelmente é o Rust Type Kit, não o Rust Token Killer"; fi
  if [ -f "$HOME/.claude/settings.json" ] && grep -q 'rtk' "$HOME/.claude/settings.json"; then ok "RTK: gancho registrado no Claude Code"
  else aviso "RTK: gancho não encontrado no ~/.claude/settings.json (rode 'rtk init -g')"; fi
else falta "RTK"; fi

if tem headroom; then ok "Headroom $(versao headroom --version)"; else falta "Headroom"; fi
if [ "${HEADROOM_BEACON:-}" = "off" ] || [ "${DO_NOT_TRACK:-}" = "1" ] || [ "${HEADROOM_TELEMETRY:-}" = "off" ] || [ "${HEADROOM_OFFLINE:-}" = "1" ]; then
  ok "Headroom: sinal anônimo desligado"
else aviso "Headroom: sinal anônimo ligado (defina HEADROOM_BEACON=off)"; fi

plugin ponytail && ok "Ponytail (plugin do Claude Code)" || falta "Ponytail"
if plugin claude-mem || [ -d "$HOME/.claude-mem" ]; then
  ok "claude-mem"
  if [ "${CLAUDE_CODE_DISABLE_AUTO_MEMORY:-}" = "1" ] || { [ -f "$HOME/.claude/settings.json" ] && grep -Eq '"autoMemoryEnabled"[[:space:]]*:[[:space:]]*false' "$HOME/.claude/settings.json"; }; then
    ok "Memória nativa do Claude Code desligada (uma memória só)"
  else aviso "Memória nativa do Claude Code (Auto-memory) ligada junto com o claude-mem: desligue em /memory -> Auto-memory -> off"; fi
else falta "claude-mem"; fi

tem skillspector && ok "SkillSpector $(versao skillspector --version)" || falta "SkillSpector"

echo
echo "Nada foi alterado. Mostre este resultado para a IA seguir o AGENTS.md."
