# Agent Instructions

Before non-trivial code, architecture, workflow, security, data, UI contract, or automation changes, use the `decision-context` skill.

Read local decision records before changing behavior:

- `docs/decisions/index.md`
- `docs/decisions/ADR-*.md`

Do not create ADRs for every change. Create or update decision records only when the work changes architecture, ownership, integration boundaries, runtime behavior, security boundaries, automation level, or long-term product direction.

Before commit or closeout, report whether this work needs:

- ledger update
- ADR update
- evidence backfill
