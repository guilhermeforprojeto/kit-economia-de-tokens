# Outros agentes além do Claude Code

| Ferramenta | Codex | Cursor | Gemini CLI | Outros |
| --- | --- | --- | --- | --- |
| ccusage | `npx @ccusage/codex@latest` | — | — | `@ccusage/opencode`, `@ccusage/amp`, `@ccusage/pi` |
| RTK | `rtk init -g --codex` | `rtk init -g --agent cursor` | `rtk init -g --gemini` | `--copilot`, `--agent windsurf`, `--agent cline` |
| Headroom | `headroom wrap codex` | — | — | `headroom wrap copilot` |
| Ponytail | `codex plugin marketplace add DietrichGebert/ponytail` e `codex plugin add ponytail@ponytail`; depois aprove os ganchos em `/hooks` | copie o `AGENTS.md` do Ponytail para o projeto | idem | idem |
| claude-mem | `npx claude-mem install` (detecta os agentes suportados) | idem | idem | idem |
| SkillSpector | funciona igual (é um programa de terminal) | idem | idem | idem |

"—" quer dizer que a documentação oficial não traz esse caminho. Confira no repositório da ferramenta antes de tentar.
