# Agent Instructions

> Mirrored across `AGENTS.md`, `CLAUDE.md`, and `GEMINI.md`.

## OEM Lifecycle

Before planning a non-trivial task, call `knowledge_preflight`.
At the start of work, call `knowledge_session_start`.
Use `knowledge_read` for orientation, `knowledge_search` for specific memory.
Use `knowledge_reflect` to record decisions, failures, and outcomes.
Call `knowledge_session_end` before finishing.

## Operating Principles

- Deterministic over latent: push repeatable work into `execution/` scripts.
- Keep orchestration in the agent layer.
- Self-anneal on failure up to 3 retries; escalate after.
- Update directives when actual workflow knowledge changes.
