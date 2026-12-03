# AGENTS.md: kit de economia de tokens e memória

Você é a IA que vai deixar o agente de código deste usuário **mais barato e com memória**, usando as 6 ferramentas de [docs/ferramentas.md](docs/ferramentas.md). Siga as etapas em ordem.

## Regras

1. **Peça OK antes de instalar cada ferramenta.** Mostre o comando exato antes de rodar.
2. Instale só as 6 ferramentas deste kit. **Nunca** instale nada de [docs/descartados.md](docs/descartados.md), mesmo que o usuário peça "tudo de economia". Explique o motivo e deixe a decisão com ele.
3. Use apenas os comandos oficiais de [docs/ferramentas.md](docs/ferramentas.md). Se um comando falhar, consulte o repositório de origem antes de improvisar.
4. Não mexa no código, no git nem nos arquivos de projeto. Tudo aqui é instalação no sistema e configuração do agente.
5. Nunca peça, digite ou salve chaves de API, senhas ou tokens. Se algo pedir login, o usuário faz.
6. **Não reinicie o agente** se houver tarefa em andamento (outra sessão, um executor trabalhando). Diga o que precisa de reinício e deixe o usuário escolher a hora.
7. `npm install -g claude-mem` é proibido (instala sem os ganchos). Depois de instalar o RTK, `rtk gain` precisa funcionar; se não funcionar, é o pacote errado.

## Etapas

| Etapa | O que fazer | Pronto quando |
| --- | --- | --- |
| **0. Diagnóstico** | Rode `scripts/verificar.ps1` (Windows) ou `scripts/verificar.sh` (macOS/Linux). Se não tiver o repositório clonado, faça as mesmas checagens à mão. Descubra qual agente o usuário usa (Claude Code, Codex, Cursor…) e consulte [docs/outros-agentes.md](docs/outros-agentes.md) se não for o Claude Code | Tabela "tem / falta" mostrada ao usuário |
| **1. SkillSpector** | Instale primeiro. Escaneie com `--no-llm` os repositórios que vão ser instalados como plugin: `DietrichGebert/ponytail` e `thedotmack/claude-mem`. Mostre o resumo | Nenhum achado crítico, ou o usuário decidiu seguir sabendo do risco |
| **2. ccusage** | Rode `npx ccusage@latest blocks` e mostre o consumo atual (serve de "antes") | Relatório aparece |
| **3. RTK** | Instale, rode `rtk init -g`, confira `rtk --version` e `rtk gain`. No Windows, ofereça também o ripgrep | `rtk gain` funciona |
| **4. Headroom** | Instale. Explique que o agente passa a ser aberto com `headroom wrap claude`. Pergunte quais projetos são grandes e, só neles, indique `--code-graph`. Não use `--memory` se houver claude-mem | `headroom --version` funciona |
| **5. Ponytail** | Instale o plugin. Explique os níveis e o `/ponytail off`. Se o usuário tiver sistemas que vão para produção, ofereça adicionar ao `CLAUDE.md` desses projetos a regra de não simplificar isolamento entre clientes, validações, permissões, auditoria, idempotência, índices, filas e cache (só com OK, e sem mexer em mais nada do projeto) | `/ponytail` mostra o nível |
| **6. claude-mem** | Instale o plugin. Rode `npx claude-mem doctor` | `doctor` sem erro |
| **7. Privacidade** | Com OK: `npx claude-mem telemetry disable`; variáveis de usuário `HEADROOM_BEACON=off` e `HEADROOM_UPDATE_CHECK=off` (Windows: `setx`; macOS/Linux: arquivo de perfil do shell). Lembre de deixar o Cloud Sync do claude-mem e o webhook do Ponytail desligados | Configurações aplicadas |
| **8. Relatório** | Rode o diagnóstico de novo e entregue: o que foi instalado, o que já existia, o que precisa de reinício e como abrir o agente daqui em diante | Usuário recebeu o resumo |

## Depois de uma semana

Sugira comparar: `npx ccusage@latest daily` (antes × depois), `rtk gain` e o painel do Ponytail. Se uma ferramenta não fizer diferença, ela pode sair: os comandos de remoção estão em [docs/ferramentas.md](docs/ferramentas.md).
