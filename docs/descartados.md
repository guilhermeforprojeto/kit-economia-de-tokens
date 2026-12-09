# O que não instalar (e por quê)

Ferramentas populares que aparecem em vídeos de "economize tokens", avaliadas para quem trabalha com projetos reais e dados de clientes.

| Ferramenta | Por que fica de fora |
| --- | --- |
| **OmniRoute** | Troca o modelo por trás do agente por provedores gratuitos. Seu código passa por serviços desconhecidos que podem guardar os dados, e o projeto anuncia "TLS stealth" (disfarçar o tráfego). Não combina com código de cliente. |
| **Claude Code Router** | Também manda o código para outros provedores. Só faz sentido com chaves pagas de provedores que você confia. |
| **Caveman** | Encurta as respostas do agente. No trabalho com código, o gasto maior está no que o agente lê, não no que escreve, e as explicações ficam truncadas. |
| **Graphify** | Mapa do código, como o codebase-memory-mcp que o Headroom já liga. Gasta tokens ao ler arquivos que não são código. |
| **Graft / Trail-code** | Também mapa do código; as descrições do mapa usam um modelo pago. Duplicaria o `--code-graph`. |
| **`headroom wrap ... --memory`** | Memória própria do Headroom. Com o claude-mem, seriam duas memórias injetando contexto. |
| **Auto-memory nativa do Claude Code junto com o claude-mem** | Não é instalada, vem ligada. Com o claude-mem, desligue em `/memory` → Auto-memory → `off` para não ter duas memórias. |

Regra geral: antes de instalar qualquer skill ou plugin novo, rode `skillspector scan <link> --no-llm`.
