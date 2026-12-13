# Memory Stack — a local, portable, five-system agent memory (explain-only)

By Suraj Singh. This repository explains a personal memory-stack design and publishes only the author's own glue (concept doc, example MCP config, transfer script). **It contains no third-party code, binaries, models, or memory contents.** The components below are upstream projects — install them from their own sources under their own licences.

## The idea

A durable agent memory is not one database. It is five systems that feed each other, all inside one portable folder, zero cloud, zero accounts:

```
memory-stack/
├── hot/         1. WORKING MEMORY — this session (fast, tiny)
├── episodic/    2. EPISODIC MEMORY — dated logs of what happened (append-only)
├── semantic/    3. SEMANTIC MEMORY — facts + knowledge graph (SQLite, queryable)
├── vectors/     4. ASSOCIATIVE MEMORY — local embeddings, semantic search (no API)
└── procedural/  5. PROCEDURAL MEMORY — skills, SOPs, standing decisions
```

1. **Working memory** — current conversation only. Small by design; consolidation compresses it into the other four. The model re-reads distilled notes, not raw history.
2. **Episodic** — dated markdown logs: decisions, errors, verified outcomes. Append-only, git-friendly. Answers "what happened on that date?" and powers provenance.
3. **Semantic** — a SQLite knowledge graph of facts about the user's world. Every fact has value, source, verified-date, and a supersedes pointer. Nothing is deleted; old facts are marked superseded so "why did we think X?" stays answerable.
4. **Associative** — local embeddings of notes/facts/skills; retrieval is cosine similarity, fully offline. The agent pulls the few most relevant fragments instead of reading everything.
5. **Procedural** — skills and standing directives that change behaviour, versioned in git.

### Consolidation loop

After every significant task:

```
working → extract facts → verify against sources → write episodic log
        → promote durable facts to semantic graph (source + date)
        → embed new text into vectors
        → promote reusable workflows to procedural skills
```

No hallucinated memory: a fact enters the graph only with a source pointer (file, tool output, message id). Unverifiable stays in episodic as "claimed".

### Portability

The memory is the folder. Move machines by packing it (`examples/transfer.sh`), untarring on the new machine, and pointing the MCP config (`examples/mcp.example.json`, placeholder paths) at the new location. SQLite needs no server; embeddings are local files. **Warning:** a packed archive contains your actual memory contents — treat it as private data, never publish or share it.

## Upstream components (not included here)

| Component | What it is | Where it slots in | Upstream |
|---|---|---|---|
| GrayMatter | Single-binary (Go) persistent memory + self-building knowledge graph, MCP server and Go library, MIT-licensed | Semantic core / portable core | https://github.com/angelnicolasc/graymatter |
| MCP Memoria (`@agrippa87/memoria-mcp`) | Local-first memory graph with web UI, run via Node | Semantic browsing UI | npm package `@agrippa87/memoria-mcp` |
| WhyCode | Links decisions to code, drift detection | Procedural ("why does this exist?") | Upstream project — install from its own source |
| HomeShed MCP | MCP tool layer | Tools on top of the stack | Upstream project — install from its own source |
| Hippocampus | FAISS-style semantic retrieval | Vectors | Upstream project — install from its own source |
| Recall | Zero-config local + multi-agent memory primitives | Working-memory coordination between agents | Upstream project — install from its own source |
| Cachly | Hosted "Brain" | Not local — deliberately skipped in this design | — |

Attribution: GrayMatter, Memoria, WhyCode, HomeShed, Hippocampus, Recall, and Cachly belong to their respective authors. Nothing of theirs is redistributed here; names are used only to describe how the author's setup integrates them. Embedding models (e.g. sentence-transformers) likewise come from their upstream publishers.

## How the author's setup wires it

- GrayMatter runs as an MCP server (`graymatter mcp serve --dir <stack>/graymatter`) and as a CLI for recall/remember from agent sessions.
- Memoria runs as a second MCP server with `MEMORIA_DIR` pointing inside the stack folder, for journal-style long-form memories.
- WhyCode keeps its data directory inside the stack so decision provenance travels with the memory.
- Session start: pull top-k relevant facts from the semantic core before substantive work. After significant tasks: run the consolidation loop above.
- This stack later fed a purpose-built successor, Ultimate Memory (append-only hash-chained store): https://github.com/surajvs2710-stack/ultimate-memory

## Repo map

| Path | Contents |
|---|---|
| `README.md` | This explanation |
| `docs/ARCHITECTURE.md` | Five-system design, consolidation, portability, trust rules |
| `examples/mcp.example.json` | Example MCP server config with placeholder paths |
| `examples/transfer.sh` | Author's pack/unpack script for moving the private stack folder |
| `AGENTS.md`, `llms.txt`, `CONTRIBUTING.md` | Agent instructions, LLM index, contribution notes |

## Status

Design + glue from a working personal setup, published as documentation. There is nothing to install from this repo alone — assemble the upstream components per the table, or start from Ultimate Memory for a single-store design.

## Licence

Apache-2.0 for the author's own text and glue in this repo — see `LICENSE`. Upstream components keep their own licences (e.g. GrayMatter is MIT).
