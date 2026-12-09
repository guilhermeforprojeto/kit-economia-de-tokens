<p align="center"><img src="cover.png" alt="Token-saving kit" width="100%"></p>

# Token-saving kit

**Six tools that make your coding agent spend less and remember more**, with the AI checking what you already have and installing the rest safely: ccusage, RTK, Headroom, Ponytail, claude-mem and SkillSpector.

🇧🇷 [Leia em português](README.md)

## How to use

In any coding AI (Claude Code, Codex, Cursor, Gemini CLI…), say:

```text
Follow https://github.com/guilhermeforprojeto/kit-economia-de-tokens: check what I already have and install what's missing, asking for my OK before each tool.
```

The AI follows [AGENTS.md](AGENTS.md): a read-only diagnosis, then one tool at a time, always with your OK.

Claude Code skill: `bash instalar.sh` (Windows: `instalar.ps1`), then `/economizar-tokens`.

Check only: `bash scripts/verificar.sh` or `scripts\verificar.ps1` (read-only).

## The kit

| Tool | What it does |
| --- | --- |
| [ccusage](https://github.com/ryoppippi/ccusage) | Shows usage and when your limit runs out |
| [RTK](https://github.com/rtk-ai/rtk) | Compresses terminal command output |
| [Headroom](https://github.com/headroomlabs-ai/headroom) | Compresses context; `--code-graph` maps the codebase |
| [Ponytail](https://github.com/DietrichGebert/ponytail) | Makes the agent reuse code instead of writing new code |
| [claude-mem](https://github.com/thedotmack/claude-mem) | Memory across sessions (replaces Claude Code's native auto memory, which the guide turns off) |
| [SkillSpector](https://github.com/NVIDIA/SkillSpector) | Checks whether a skill is safe before you install it |

Not included, and why: [docs/descartados.md](docs/descartados.md) (OmniRoute, Claude Code Router, Caveman, Graphify, Graft). Docs are in Portuguese; the AI reads them in any language.

Authors' savings numbers are self-reported: measure your own with `npx ccusage@latest daily`, `rtk gain` and the Ponytail board. claude-mem and Headroom ship with anonymous analytics on; the guide turns both off with your OK.

## Credits

All tool work belongs to their authors; this repo only organizes installation. Each tool has its own license. This repo: [CC BY 4.0](LICENSE).
