# Hanria OpenRelay Agent Skills (`skills.sh` Live Bundle)

> **Release Status:** **LIVE (Apache-2.0 Thin Edge)** — Stage 1–3 public distribution live across GitHub, `skills.sh`, npm (`@hanria/openrelay-mcp-bridge@0.1.0`), and the Official MCP Registry (`ai.hanria/openrelay-verify@0.1.0`). Hanria Core remains pre-GA (`pre_activation_hold: true`).

Zero-account, zero-crypto agent skills for running **OpenRelay** and cryptographically signed **Local Tag Model (TLM)** packs across 75+ coding and autonomous agent harnesses (`Claude Code`, `Codex CLI`, `Cursor`, `OpenCode`, `OpenClaw`, `Kiro`).

## One-Command Install

```bash
npx skills add hanria-ai/openrelay-skills
```

Or install an individual skill:

```bash
npx skills add hanria-ai/openrelay-skills --skill openrelay-local-verify
npx skills add hanria-ai/openrelay-skills --skill strict-mcp-tool-guard
npx skills add hanria-ai/openrelay-skills --skill skill-supply-chain-guard
```

## Included Skills

- **`openrelay-local-verify`** — Non-interactive 60-second OpenRelay edge setup (`openrelay init --json --verify`), signature verification, and proof-carrying ROI receipt inspection.
- **`strict-mcp-tool-guard`** — Routes local model tool calls through a signed TLM pack via `--ollama-compat` to prevent JSON schema drift and multi-step tool-call loops.
- **`skill-supply-chain-guard`** — Screens untrusted `SKILL.md` instructions and tool outputs for hidden prompt-injection payloads and critical security regressions before execution.
