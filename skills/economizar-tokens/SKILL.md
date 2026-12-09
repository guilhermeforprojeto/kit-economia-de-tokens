---
name: economizar-tokens
description: Confere e instala o kit de economia de tokens e memória do agente de código (ccusage, RTK, Headroom, Ponytail, claude-mem e SkillSpector), com OK a cada passo e configurações de privacidade. Use quando o usuário pedir para economizar tokens, gastar menos, dar memória ao agente ou conferir o que já está instalado.
---

# Economizar tokens

Referência completa: https://github.com/guilhermeforprojeto/kit-economia-de-tokens (AGENTS.md e docs/ferramentas.md). Sem internet, use o resumo abaixo.

## Regras

- Peça OK antes de cada instalação e mostre o comando.
- Não mexa em código, git ou arquivos de projeto. Não peça chaves nem senhas.
- Não reinicie o agente com tarefa em andamento.
- Nunca instale OmniRoute, Claude Code Router, Caveman, Graphify, Graft/Trail ou `headroom --memory` junto com o claude-mem.
- Uma memória só: com o claude-mem, a Auto-memory nativa do Claude Code fica desligada.

## Ordem

0. **Diagnóstico** (só leitura): Node, Python, uv e quais das 6 já existem. Mostre "tem / falta".
1. **SkillSpector**: `uv tool install --python 3.13 git+https://github.com/NVIDIA/skillspector.git` (ou `python -m pip install --upgrade skillspector`). Escaneie `https://github.com/DietrichGebert/ponytail` e `https://github.com/thedotmack/claude-mem` com `--no-llm`.
2. **ccusage**: `npx ccusage@latest blocks` (consumo de antes).
3. **RTK**: Windows `winget install rtk-ai.rtk`; macOS/Linux `brew install rtk`. Depois `rtk init -g` (em outro agente, use a opção dele em docs/outros-agentes.md). Confira `rtk --version` **e** `rtk gain`.
   - **Windows, conferir o bash (obrigatório):** os ganchos e os comandos do agente rodam pelo bash (Git Bash ou WSL), não pelo PowerShell. Se esse bash não achar o `rtk`, aparece `PreToolUse:Bash hook failed ... rtk: command not found` (exit 127) e a economia não acontece.
   - Teste: `bash -lc "command -v rtk || echo FALTA"`.
   - Se der `FALTA`, a causa mais comum é o editor ou o terminal terem sido abertos antes da instalação, com o PATH antigo. Feche **todas** as janelas do editor e dos terminais, abra de novo e teste outra vez.
   - Se ainda der `FALTA`, ache a pasta no PowerShell: `Split-Path (Get-Command rtk).Source` (normalmente `%LOCALAPPDATA%\Microsoft\WinGet\Links`). Com OK, acrescente no `~/.bashrc` desse bash: `export PATH="$PATH:/c/Users/<usuario>/AppData/Local/Microsoft/WinGet/Links"` (Git Bash) ou `export PATH="$PATH:/mnt/c/Users/<usuario>/AppData/Local/Microsoft/WinGet/Links"` (WSL).
   - Não troque o caminho só dentro do gancho: o gancho reescreve os comandos para `rtk ...`, e esses comandos também precisam achar o `rtk` pelo PATH.
   - Confira no agente: rode um comando Bash simples, como `git status`. Não pode aparecer `hook failed` nem `command not found`.
4. **Headroom**: `uv tool install --python 3.13 "headroom-ai[all]"` (ou `pip install "headroom-ai[all]"`). Abrir com `headroom wrap claude`; `--code-graph` só em projetos grandes.
   - Avise o usuário: com o Headroom, o `/status` do Claude Code mostra `Anthropic base URL: http://127.0.0.1:8787`. É o proxy local do Headroom, e isso é esperado. O Headroom só repassa as chamadas para o provedor do próprio agente e não liga um agente a outro.
   - Se o usuário instalou o Headroom como serviço fixo, a variável `ANTHROPIC_BASE_URL` fica nas variáveis do usuário e vale até quando ele abre só `claude`. Explique isso e mostre como desfazer, se ele pedir.
5. **Ponytail** (no Claude Code, uma linha por vez): `/plugin marketplace add DietrichGebert/ponytail` e `/plugin install ponytail@ponytail`. Liga com `/ponytail`, desliga com `/ponytail off`.
6. **claude-mem**: `/plugin marketplace add thedotmack/claude-mem` e `/plugin install claude-mem` (nunca `npm i -g`). Conferir com `npx claude-mem doctor`.
   - Com OK, desligue a memória automática nativa: `/memory` → Auto-memory → `off` (grava `"autoMemoryEnabled": false` no `~/.claude/settings.json`, global). Sem isso, o agente carrega duas memórias em toda sessão.
7. **Privacidade** (com OK): `npx claude-mem telemetry disable`; `HEADROOM_BEACON=off` e `HEADROOM_UPDATE_CHECK=off` como variáveis do usuário.
8. **Relatório**: diga se a Auto-memory nativa está `off`; o que instalou, o que já existia, o que precisa de reinício e como abrir o agente agora. No Windows, diga se o teste do `rtk` pelo bash passou.

Comece pelo diagnóstico.
