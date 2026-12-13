# Architecture

## Principle
One portable directory, zero cloud, zero accounts, survives machine death. Five memory systems feed each other; no single server is the memory.

## The five systems
1. **Working (hot)** — session-scoped, tiny; consolidation drains it into the durable systems.
2. **Episodic** — append-only dated logs; the provenance layer ("who said this, when").
3. **Semantic** — SQLite fact graph; each fact: value, source pointer, verified date, supersedes pointer. Supersede, never delete.
4. **Associative (vectors)** — local embeddings + cosine retrieval; top-k fragments instead of full-history injection.
5. **Procedural** — skills/SOPs/standing rules, versioned; changes behaviour, not just recall.

## Consolidation loop
After significant work: extract facts → verify against sources → episodic log → promote durable facts (with source + date) → embed → promote reusable workflows to skills. A fact without a source pointer stays "claimed" in episodic and never enters the semantic graph.

## Integration shape
Components are reached over MCP where available (GrayMatter, Memoria, HomeShed) with all data directories inside the stack folder, so the folder is the unit of backup and transfer. Example wiring: `examples/mcp.example.json` (placeholder paths only).

## Trust and privacy rules
- Memory contents are private data: databases, journals, vectors, and packed archives are never published or shared.
- Credentials never enter memory; a fact asserting a secret exists may be stored, the secret value may not.
- Stored facts never replace fresh verification for decisions that depend on current state.
- Third-party components and models are installed from upstream under their own licences; this repo redistributes none of them.
