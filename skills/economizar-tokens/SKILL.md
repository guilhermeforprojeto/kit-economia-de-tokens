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

## Ordem

0. **Diagnóstico** (só leitura): Node, Python, uv e quais das 6 já existem. Mostre "tem / falta".
1. **SkillSpector**: `uv tool install --python 3.13 git+https://github.com/NVIDIA/skillspector.git` (ou `python -m pip install --upgrade skillspector`). Escaneie `https://github.com/DietrichGebert/ponytail` e `https://github.com/thedotmack/claude-mem` com `--no-llm`.
2. **ccusage**: `npx ccusage@latest blocks` (consumo de antes).
3. **RTK**: Windows `winget install rtk-ai.rtk`; macOS/Linux `brew install rtk`. Depois `rtk init -g`. Confira `rtk --version` **e** `rtk gain`.
4. **Headroom**: `uv tool install --python 3.13 "headroom-ai[all]"` (ou `pip install "headroom-ai[all]"`). Abrir com `headroom wrap claude`; `--code-graph` só em projetos grandes.
5. **Ponytail** (no Claude Code, uma linha por vez): `/plugin marketplace add DietrichGebert/ponytail` e `/plugin install ponytail@ponytail`. Liga com `/ponytail`, desliga com `/ponytail off`.
6. **claude-mem**: `/plugin marketplace add thedotmack/claude-mem` e `/plugin install claude-mem` (nunca `npm i -g`). Conferir com `npx claude-mem doctor`.
7. **Privacidade** (com OK): `npx claude-mem telemetry disable`; `HEADROOM_BEACON=off` e `HEADROOM_UPDATE_CHECK=off` como variáveis do usuário.
8. **Relatório**: o que instalou, o que já existia, o que precisa de reinício e como abrir o agente agora.

Comece pelo diagnóstico.
