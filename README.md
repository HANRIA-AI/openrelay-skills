# Hanria OpenRelay Agent Skills (`skills.sh` Live Bundle)

> **Release Status:** **LIVE (Apache-2.0 Thin Edge)** — Stage 1–3 public distribution live across GitHub, `skills.sh`, npm (`@hanria/openrelay-mcp-bridge@0.1.0`), and the Official MCP Registry (`ai.hanria/openrelay-verify@0.1.0`). Hanria Core remains pre-GA (`pre_activation_hold: true`).

Zero-account, zero-crypto advisory agent skills (cannot enforce) for local verification, prompt-injection screening, and preparing for **OpenRelay** (`GA_STAGED_FOR_PUBLISH`, `pre_activation_hold: true`) and cryptographically signed **Local Tag Model (TLM)** packs (pre-GA — not live) across 75+ coding and autonomous agent harnesses (`Claude Code`, `Codex CLI`, `Cursor`, `OpenCode`, `OpenClaw`, `Kiro`).

## Why 23 ms Transport Alone Isn't Enough (Design Model — Not Live)

Fast transport (23 ms) solves reach, not counterparty risk. Without deterministic verification and slashable standing, receiving agents reject unknown callers or fall back to human approval queues (`T_eff = t_transport + t_exec + t_human_queue`, much greater than 23 ms). In HANRIA's internal-zone design (`preActivationHold: true`, not live), re-executable proofs + slashable standing target `AUTO_EXECUTE` (`t_human_queue = 0` in the internal zone; Principal of Record at the external boundary). Live today (advisory-only; cannot enforce): Ed25519 receipts at `https://check.hanria.ai` and local stdio SHA-256 hash-bound ROI receipts via `@hanria/openrelay-mcp-bridge@0.1.0`. Machine JSON: `https://hanria.ai/wild-agents/explain.json`.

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
