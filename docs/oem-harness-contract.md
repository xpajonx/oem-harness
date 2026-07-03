# OEM Harness Contract

## Purpose

A harness is the set of conventions, files, and lifecycle steps that make a
coding-agent project deterministic, inspectable, and persistent across sessions.

## Contract

1. **OEM is the memory layer.** Every harness anchors on `.oem/`. No root-level
   memory files. No manual prompt-maintenance.

2. **Directives encode workflows.** One SOP per pipeline, stored in `directives/`.
   Update directives when the actual workflow changes — not before, not after.

3. **Scripts are deterministic.** Repeatable transforms, file ops, and automation
   live in `execution/`. Ad-hoc agent calls are orchestration, not execution.

4. **Evals measure quality.** Per-pipeline eval directories under `evals/` with
   `prompt.md`, `rubric.md`, `README.md`, `checklist.json`. Run via dedicated
   read-only eval subagents.

5. **Tests gate commits.** Gate tests under `tests/` are deterministic, local,
   and <2s per test. Run via `init.sh` stable gate before every commit.

6. **Docs update with code.** If the behavior changed, the doc changed in the
   same commit. No post-hoc documentation.

7. **init.sh is the harness entrypoint.** It checks files, runs gate tests,
   reports partial concerns, and exits 0. Non-fatal by design.

## OEM Tool Surface

| Tool | When to Use |
|------|-------------|
| `knowledge_preflight` | Before planning non-trivial tasks |
| `knowledge_session_start` | Beginning work session |
| `knowledge_read` | Orientation and project conventions |
| `knowledge_search` | Specific memory queries |
| `knowledge_reflect` | Recording decisions, failures, outcomes |
| `knowledge_session_end` | Finalizing session |
| `knowledge_source_search` | Finding implementation in source files |
| `knowledge_source_read` | Reading source files with bounded ranges |

## Error Handling

- Script errors raise non-zero → harness stops, user inspects.
- No automatic retry, no fallback, no LLM-based recovery.
- Escalate after 3 retries if self-annealing fails.

## License

MIT
