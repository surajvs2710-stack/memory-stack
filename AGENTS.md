# AGENTS.md — Memory Stack (explain-only)

Instructions for AI coding agents working in this repo.

## What this repo is
Documentation and the author's own glue for a five-system local agent-memory design (working / episodic / semantic / associative / procedural) built from upstream components: GrayMatter, MCP Memoria, WhyCode, HomeShed MCP, Hippocampus, Recall. See `README.md` and `docs/ARCHITECTURE.md`.

## Hard rules
1. Explain-only: never add third-party code, binaries, models, or weights to this repo. Link upstream instead, with attribution.
2. Never add memory contents: no databases, journals, facts, vectors, logs, or packed archives. `examples/transfer.sh` packs a private stack — its output must never be committed.
3. Example configs use placeholder paths only (`/path/to/...`); no real usernames, hostnames, emails, or credentials.
4. Keep status claims honest: this repo alone installs nothing; the working successor store is Ultimate Memory.

## Map
- `README.md` — design, upstream table, wiring. `docs/ARCHITECTURE.md` — invariants.
- `examples/mcp.example.json` — placeholder MCP config. `examples/transfer.sh` — private pack/unpack glue.

## Verification
- `bash -n examples/transfer.sh` and `python3 -m json.tool examples/mcp.example.json` must pass.
- Grep the tree for personal identifiers and secret patterns before any commit.
