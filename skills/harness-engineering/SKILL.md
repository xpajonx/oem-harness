---
name: harness-engineering
description: Initialize and harden agent project harnesses around OEM memory. Use when starting a new project, adding the OEM lifecycle to an existing repo, auditing or upgrading harness conventions (AGENTS.md, directives, execution, evals, tests, init.sh, docs), or diagnosing harness drift. Covers OEM session lifecycle, deterministic execution scripts, evals/tests/docs standards, and the init.sh stable gate.
---

# Harness Engineering

Initialize and harden agent project harnesses around **OpenEmpiric (OEM)** memory.

## References

- **OEM Repository**: https://github.com/xpajonx/openempiric
- **OEM Lifecycle**: `knowledge_preflight` → `knowledge_session_start` → `knowledge_read` → `knowledge_search` → `knowledge_reflect` → `knowledge_session_end`
- **OEM Installation**: `uv tool install "git+https://github.com/xpajonx/openempiric.git#subdirectory=packages/oem-knowledge[semantic]"`

## When to Use

- Starting a new agent project that uses OEM for project memory.
- Adding OEM lifecycle to an existing repository.
- Auditing or upgrading harness conventions (directives, execution tools, evals, tests, docs, init.sh).
- Diagnosing harness drift or stale conventions.
- Setting up deterministic execution scripts over ad-hoc agent logic.

## Core Principles

1. **Deterministic over latent space** — repeatable work goes into scripts (`execution/`), not agent prompts. LLM handles orchestration; scripts handle logic.
2. **OEM memory first** — project memory lives in `.oem/`, not root files. Use OEM MCP tools (`knowledge_read`, `knowledge_search`, `knowledge_reflect`, `knowledge_session_end`) instead of maintaining memory manually.
3. **Harness as code** — conventions are encoded in `AGENTS.md`, `directives/`, `execution/`, `evals/`, `tests/`, `docs/`, and `init.sh`. If the workflow changes, update the files.
4. **Gate what matters** — `init.sh` is the stable gate. It runs deterministic checks (harness files, key tests, eval availability). Fast, free, local. Run before every committed change.
5. **Copy full, not "good enough"** — the marginal cost of completeness is near zero. Ship the whole thing: tests, evals, docs, directives. Not placeholders.

## OEM Lifecycle for Agents

Every harness engineering session follows this lifecycle:

```
knowledge_preflight   →  before planning a non-trivial task
knowledge_session_start  →  when beginning work
knowledge_read        →  orientation, project background, conventions
knowledge_search      →  specific memory queries
knowledge_reflect     →  record decisions, failures, constraints, outcomes
knowledge_session_end →  before finishing
```

## Standard Harness Layout

```
<project-root>/
├── AGENTS.md              # Agent instructions (also CLAUDE.md, GEMINI.md mirrors)
├── README.md              # Project overview
├── init.sh                # Stable gate — harness checks + tests
├── directives/            # Active SOPs (one file per pipeline/domain)
├── execution/             # Deterministic scripts (one concern per file)
├── evals/                 # Prompt + rubric + checklist per eval type
│   ├── <eval-name>/
│   │   ├── README.md
│   │   ├── prompt.md
│   │   ├── rubric.md
│   │   └── checklist.json
│   └── scripts/           # Eval runner scripts
├── tests/                 # Gate tests (deterministic, local, <2s)
└── docs/                  # Architecture, contracts, operating models
```

## Template Files

Templates for each harness component live in this monorepo under `templates/`:

| Template | Path |
|----------|------|
| AGENTS.md | `templates/opencode/AGENTS.md` |
| OEM .gitignore snippet | `templates/oem/gitignore-snippet` |
| init.sh | `templates/harness/init.sh` |

## OEM .gitignore Policy

Commit-friendly: `.oem/wiki/**`, `.oem/concept_registry.json`
Ignore: `.oem/state/`, `.oem/reports/`, `.oem/backups/`, `*.sqlite`, `*.db`, `.oem/.cache/`, `.oem/.runtime/`

## init.sh Stable Gate

Every harness needs an `init.sh` that:
1. Checks harness files exist (AGENTS.md, README.md, etc.)
2. Runs stable gate tests (deterministic, <2s each)
3. Checks eval availability
4. Reports any partial concerns but exits 0 (non-fatal harness evaluation)

## Sequential Execution Pattern

When a task decomposes into independent pieces, fan out to parallel sessions working in separate services/domains. Coordinate at the contract boundary. Serial work on parallelizable units is wasted wall-clock.

## Locking & Commit

After completing a task:
1. Commit and push (stage, clear message, push to remote).
2. Report what to restart (which service/program to restart).
3. If root `sudo` restart is needed, list the commands for the user — never run them.

## Restart Requirement

After installing this skill or changing `AGENTS.md`, the agent must restart to pick up the new instructions. Tell the user to quit and restart their coding agent.

## License

MIT
