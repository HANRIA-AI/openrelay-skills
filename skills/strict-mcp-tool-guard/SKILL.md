---
name: strict-mcp-tool-guard
description: Enforce strict typed JSON tool-call validation and local LTM verification over Ollama or LM Studio via OpenRelay proxy mode.
---

# Strict MCP Tool Guard

Use this skill when running local open-weight models (`Qwen3`, `Gemma 4`, `Llama 3`, `Muse Glimmer`) inside multi-step MCP or coding agent loops where malformed JSON arguments or tool-call loops cause silent failures.

## When to Use

- Routing local inference through `openrelay serve --ollama-compat` for typed frameworks (`PydanticAI`, `LangGraph`, `CrewAI`, `OpenCode`, `Codex CLI`).
- Verifying that emitted tool calls match declared MCP JSON schemas before invoking side-effecting tools.

## Workflow

1. Verify the local OpenRelay proxy is healthy and advertising available models on `127.0.0.1:11435` path `/v1/models`.
2. Send chat and tool completions to `127.0.0.1:11435` path `/v1/chat/completions`.
3. Inspect the response headers `X-Hanria-Receipt-SHA256` and `X-Hanria-Guard-Status`:
   - `PASS_VERIFIED`: tool-call schema validated and critical-mutant checks passed.
   - `BLOCKED_SCHEMA_DRIFT`: malformed tool arguments intercepted before execution; retry with the returned structured schema error.
4. Keep local LTM packs updated via signed daily scar-tissue deltas (`p99 <= 50 ms`, zero base model reload).
