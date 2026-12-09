# As 6 ferramentas

Comandos conferidos em 2026-12-03 nas páginas oficiais. Se algum mudou, vale o que está no repositório de origem.

## 1. ccusage: quanto você está gastando

- **Faz:** lê os registros locais do Claude Code e mostra consumo por dia, sessão e janela de 5 horas. Não economiza nada; mostra onde economizar.
- **Instalar:** nada a instalar. Roda com `npx ccusage@latest` (ou `bunx ccusage`).
- **Usar:** `npx ccusage@latest blocks` (janelas de 5 horas), `npx ccusage@latest daily`, `npx ccusage@latest session`.
- **Privacidade:** a análise é local. `--offline` usa preços em cache, sem rede.
- **Licença:** MIT · [ryoppippi/ccusage](https://github.com/ryoppippi/ccusage)

## 2. RTK: saída de comandos enxuta

- **Faz:** intercepta comandos de terminal (`git status`, testes, builds) e entrega ao agente uma versão compacta.
- **Instalar:**
  - Windows: `winget install rtk-ai.rtk` (e, recomendado, `winget install BurntSushi.ripgrep.MSVC`)
  - macOS e Linux: `brew install rtk`, ou o script oficial do repositório
  - Depois: `rtk init -g` (registra o gancho no `~/.claude/settings.json`) e reinicie o agente
- **Verificar:** `rtk --version` **e** `rtk gain`. Se `rtk gain` não existir, você instalou outro projeto com o mesmo nome (Rust Type Kit): desinstale e use um dos métodos acima.
- **Limite:** só pega comandos de terminal. As ferramentas Read, Grep e Glob do Claude Code não passam por ele.
- **Privacidade:** telemetria desligada por padrão.
- **Desfazer:** `rtk init -g --uninstall` e depois `winget uninstall rtk-ai.rtk` (ou `brew uninstall rtk`).
- **Licença:** Apache-2.0 + BUSL-1.1 na parte "engine". Uso em produção é livre; oferecer o RTK como produto ou serviço a terceiros exige falar com os autores. · [rtk-ai/rtk](https://github.com/rtk-ai/rtk)

## 3. Headroom: contexto comprimido

- **Faz:** fica entre o agente e o modelo e tira o desperdício do que o modelo lê (logs repetidos, saídas longas).
- **Instalar** (Python 3.11+): `uv tool install --python 3.13 "headroom-ai[all]"` ou `pip install "headroom-ai[all]"`
- **Usar:** abra o agente com `headroom wrap claude` em vez de `claude`.
- **Mapa do código (opcional):** `headroom wrap claude --code-graph` liga o codebase-memory-mcp. Vale em projetos grandes (centenas de arquivos, várias partes conversando); em projetos pequenos não muda nada.
- **Não use `--memory`** se você tem o claude-mem: seriam duas memórias injetando contexto.
- **Privacidade:** envia um sinal anônimo de uso por padrão. Para desligar, defina `HEADROOM_BEACON=off` (ou `DO_NOT_TRACK=1`) e `HEADROOM_UPDATE_CHECK=off`.
- **Desfazer:** `headroom unwrap claude`.
- **Licença:** Apache-2.0 · [headroomlabs-ai/headroom](https://github.com/headroomlabs-ai/headroom)

## 4. Ponytail: menos código escrito

- **Faz:** antes de escrever código novo, o agente reaproveita o que existe no projeto, a biblioteca padrão e recursos nativos. Diz não cortar validação, segurança ou acessibilidade.
- **Instalar** (no Claude Code, uma linha por vez):
  ```
  /plugin marketplace add DietrichGebert/ponytail
  /plugin install ponytail@ponytail
  ```
- **Usar:** `/ponytail` liga (níveis `lite`, `full`, `ultra`); `/ponytail off` desliga.
- **Ganho real:** um teste independente mediu cerca de −15% de código e −10% de custo, bem abaixo do anunciado. Rende mais em telas, formulários e componentes.
- **Cuidado em sistemas que vão escalar:** escreva no `CLAUDE.md` do projeto que ele não pode simplificar isolamento entre clientes, validações, permissões, auditoria, idempotência, índices, filas e cache.
- **Privacidade:** o painel de custos fica em `~/.config/ponytail/band/`. Deixe "Webhook URL" em branco.
- **Desfazer:** `/plugin uninstall ponytail`.
- **Licença:** MIT · [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail)

## 5. claude-mem: memória entre sessões

- **Faz:** registra o que o agente fez, resume e devolve o contexto relevante nas próximas sessões.
- **Instalar** (Node 20.19+ ou 22.12+), no Claude Code:
  ```
  /plugin marketplace add thedotmack/claude-mem
  /plugin install claude-mem
  ```
  Ou, para vários agentes de uma vez: `npx claude-mem install`. **Não use** `npm install -g claude-mem`: instala só a biblioteca, sem os ganchos.
- **Verificar / consertar:** `npx claude-mem doctor`.
- **Desligue a memória nativa do Claude Code:** o Claude Code tem uma memória automática própria (Auto-memory), ligada por padrão. Com as duas ligadas, cada sessão recebe duas memórias, uma repetindo a outra. Depois de instalar o claude-mem, no Claude Code: `/memory` → Auto-memory → `off`. Isso grava `"autoMemoryEnabled": false` no `~/.claude/settings.json` e vale para todos os projetos. Os `CLAUDE.md` continuam funcionando normalmente; só a memória automática para.
- **Privacidade:** os dados ficam em `~/.claude-mem`. Estatísticas anônimas vêm **ligadas**: desligue com `npx claude-mem telemetry disable`. O Cloud Sync é opcional e envia a memória para fora; deixe desligado em projetos com dados de clientes.
- **Desfazer:** `/plugin uninstall claude-mem` (a pasta `~/.claude-mem` fica; apague só se quiser perder a memória). Se tirar o claude-mem, ligue de novo a Auto-memory em `/memory`.
- **Licença:** Apache-2.0 · [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem)

## 6. SkillSpector: confira antes de instalar

- **Faz:** analisa uma skill, plugin ou repositório e aponta código malicioso, injeção de prompt e dependências com falhas conhecidas.
- **Instalar** (Python 3.12 ou 3.13): `uv tool install --python 3.13 git+https://github.com/NVIDIA/skillspector.git` ou `python -m pip install --upgrade skillspector`
- **Usar:** `skillspector scan https://github.com/usuario/skill --no-llm` (sem chave). A análise com IA é opcional; `SKILLSPECTOR_PROVIDER=claude_cli` usa o login do Claude Code que você já tem.
- **Windows:** `--output` não funciona; o resultado sai na tela.
- **Verificar:** `skillspector --version`.
- **Desfazer:** `uv tool uninstall skillspector` (ou `pip uninstall skillspector`).
- **Licença:** Apache-2.0 · [NVIDIA/SkillSpector](https://github.com/NVIDIA/SkillSpector)
