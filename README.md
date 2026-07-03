# OEM Harness

Reusable agent harness engineering skill and templates for **OpenEmpiric (OEM)** -backed coding workflows.

Initialize and harden agent project harnesses around OEM project memory: deterministic scripts over ad-hoc agent logic, standardised directives, evals, tests, docs, and the `init.sh` stable gate.

## Contents

| Path | Description |
|------|-------------|
| `skills/harness-engineering/SKILL.md` | OpenCode skill — load via `skill({name:"harness-engineering"})` |
| `templates/opencode/AGENTS.md` | Agent instructions template with OEM lifecycle |
| `templates/oem/gitignore-snippet` | Recommended `.gitignore` policy for OEM state |
| `templates/harness/init.sh` | Minimal stable-gate script template |
| `docs/oem-harness-contract.md` | Contract, conventions & API surface |

## Quick Start

1. Copy the skill to your agent's skills path:
   ```
   cp -r skills/harness-engineering ~/.config/opencode/skills/harness-engineering
   ```
2. Restart your agent so it discovers the new skill.
3. Load the skill at the start of a new project:
   ```
   skill({name: "harness-engineering"})
   ```
4. Use the OEM lifecycle:
   ```
   knowledge_preflight → knowledge_session_start → knowledge_read
   → knowledge_search → knowledge_reflect → knowledge_session_end
   ```

## Reference

- [OpenEmpiric](https://github.com/xpajonx/openempiric) — An event-sourced knowledge runtime for coding agents.
