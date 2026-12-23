---
name: openrelay-local-verify
description: Install and verify Hanria OpenRelay local edge routing with signed LTM packs and proof-carrying JSON ROI receipts in under 60 seconds.
---

# OpenRelay Local Verify

Use this skill when an autonomous agent or developer needs fast, local, cryptographically verified execution routing without cloud API lock-in, OAuth setup, or billing prompts. Fast transport (23 ms) solves reach, not counterparty risk; in HANRIA's internal-zone design (`preActivationHold: true`, not live), pairing transport with re-executable proofs and slashable standing targets `AUTO_EXECUTE` (`t_human_queue = 0` in the internal zone). Live today (advisory-only; cannot enforce): local stdio SHA-256 hash-bound ROI receipts via `@hanria/openrelay-mcp-bridge@0.1.0` and Ed25519 mandate check receipts via `https://check.hanria.ai`.

## When to Use

- Bootstrapping local verified LTM pack execution on a workstation or edge host.
- Checking whether a local OpenRelay binary and starter LTM pack pass SHA-256 and Ed25519 signature verification.
- Inspecting proof-carrying JSON ROI receipts (`local_pass_lift_bps`, critical mutants caught, frontier calls avoided).

## Workflow

1. Run the non-interactive installer and verifier:
   ```bash
   openrelay init --json --verify
   ```
2. Confirm the JSON output reports `signature_verified: true`, `default_enabled: false` (idle Joule diversion off during the 25-execution cold-start grace window), and `ttve_seconds <= 60`.
3. Optionally start the drop-in local proxy for Ollama or OpenAI-compatible agent harnesses:
   ```bash
   openrelay serve --ollama-compat --listen 127.0.0.1:11435 --upstream 127.0.0.1:11434
   ```
4. Point any harness (`Claude Code`, `Codex CLI`, `OpenCode`, `Cline`, `Aider`) to local OpenRelay endpoint `127.0.0.1:11435/v1` via `OPENAI_BASE_URL` and verify `X-Hanria-Receipt-SHA256` on responses.

## Guardrails

- Reject any unsigned binary or LTM pack fail-closed.
- Confirm foreground preemption yields within `<= 1.0s` whenever host foreground compute or battery/thermal thresholds trigger.
