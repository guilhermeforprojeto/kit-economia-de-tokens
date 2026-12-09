<p align="center"><img src="cover.png" alt="Kit de economia de tokens" width="100%"></p>

# Kit de economia de tokens

**Seis ferramentas para o seu agente de código gastar menos e lembrar mais**, com a IA conferindo o que você já tem e instalando o resto com segurança: ccusage, RTK, Headroom, Ponytail, claude-mem e SkillSpector.

🇺🇸 [Read in English](README.en.md)

## Como usar

Em qualquer IA de código (Claude Code, Codex, Cursor, Gemini CLI…), mande:

```text
Siga https://github.com/guilhermeforprojeto/kit-economia-de-tokens: confira o que eu já tenho e instale o que faltar, pedindo meu ok a cada ferramenta.
```

A IA segue o [AGENTS.md](AGENTS.md): faz um diagnóstico só de leitura, mostra o que tem e o que falta, e instala uma ferramenta por vez, sempre pedindo seu ok.

### Ou instale como skill (Claude Code)

```bash
git clone https://github.com/guilhermeforprojeto/kit-economia-de-tokens
cd kit-economia-de-tokens
bash instalar.sh          # Windows: powershell -ExecutionPolicy Bypass -File instalar.ps1
```

Depois, em qualquer projeto: `/economizar-tokens`.

### Só quer saber o que já tem?

```bash
bash scripts/verificar.sh                                          # macOS / Linux
powershell -ExecutionPolicy Bypass -File scripts\verificar.ps1     # Windows
```

Os scripts só leem; não instalam nem alteram nada.

## O kit

| Ferramenta | O que faz | Onde economiza |
| --- | --- | --- |
| [ccusage](https://github.com/ryoppippi/ccusage) | Mostra o consumo e quando o limite acaba | Você enxerga onde está o gasto |
| [RTK](https://github.com/rtk-ai/rtk) | Enxuga a saída de comandos de terminal | O que o agente lê do terminal |
| [Headroom](https://github.com/headroomlabs-ai/headroom) | Comprime o contexto antes de chegar ao modelo; com `--code-graph`, mapeia o código | O que o agente lê em geral |
| [Ponytail](https://github.com/DietrichGebert/ponytail) | Faz o agente reaproveitar código em vez de escrever do zero | O que o agente escreve |
| [claude-mem](https://github.com/thedotmack/claude-mem) | Memória entre sessões (substitui a Auto-memory nativa do Claude Code, que o roteiro desliga) | Explicar tudo de novo a cada sessão |
| [SkillSpector](https://github.com/NVIDIA/SkillSpector) | Confere se uma skill é segura antes de instalar | Segurança, não tokens |

Detalhes, privacidade e como desfazer cada uma: [docs/ferramentas.md](docs/ferramentas.md). Outros agentes: [docs/outros-agentes.md](docs/outros-agentes.md).

## O que não instalar

OmniRoute, Claude Code Router, Caveman, Graphify, Graft e a memória própria do Headroom ficam de fora. A memória automática nativa do Claude Code também é desligada quando o claude-mem entra: duas memórias só repetem contexto. Os motivos estão em [docs/descartados.md](docs/descartados.md): alguns mandam seu código para provedores desconhecidos, outros só duplicam o que o kit já faz.

## Expectativa realista

Os números dos autores são medidos por eles mesmos. Um teste independente do Ponytail, por exemplo, mediu cerca de 10% de economia, contra os 20% anunciados. Meça o seu caso: rode `npx ccusage@latest daily` antes e uma semana depois, e use `rtk gain` e o painel do Ponytail.

## Privacidade

Duas ferramentas vêm com estatísticas anônimas ligadas: o claude-mem e o Headroom. O roteiro desliga as duas, com o seu ok. Nenhuma das seis precisa de chave de API para funcionar.

## Créditos

Todo o trabalho das ferramentas é dos autores: [ryoppippi](https://github.com/ryoppippi/ccusage), [rtk-ai](https://github.com/rtk-ai/rtk), [headroomlabs-ai](https://github.com/headroomlabs-ai/headroom), [DietrichGebert](https://github.com/DietrichGebert/ponytail), [thedotmack](https://github.com/thedotmack/claude-mem) e [NVIDIA](https://github.com/NVIDIA/SkillSpector). Este repositório só organiza a instalação. Cada ferramenta tem a sua licença.

## Outros repositórios da série

- [seguranca-com-ia](https://github.com/guilhermeforprojeto/seguranca-com-ia): revisão de segurança feita pela IA
- [saas-no-cpanel](https://github.com/guilhermeforprojeto/saas-no-cpanel): transforme seu sistema em SaaS no cPanel
- [design-para-sistema-web](https://github.com/guilhermeforprojeto/design-para-sistema-web): painel limpo e consistente

## Licença

[CC BY 4.0](LICENSE) para os textos e scripts deste repositório.
