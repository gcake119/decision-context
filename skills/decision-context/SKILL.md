---
name: decision-context
description: Load and enforce ADR-style design decision context for non-trivial or decision-impacting repository work. Use before architecture, workflow, security, data, UI contract, automation, runtime, integration, or long-term product direction changes; before commit or closeout when ADR ledger, ADR files, or evidence backfill may need updates.
---

# Decision Context

Use this skill to help agents maintain ADR-style design decision records during AI-assisted development. The goal is to keep design rationale, implementation state, and evidence traceable for both humans and agents.

Do not use this skill for simple status checks, read-only inspection, pure test reruns, low-risk formatting, typo fixes, or changes with no product, workflow, architecture, security, UI, data, automation, runtime, or reporting meaning.

## Purpose

Load project decisions as active context so new work does not forget product boundaries, architecture decisions, automation limits, security constraints, UI contracts, workflow ownership, data semantics, or evidence status.

Decision Context does not create ADRs for every change. It asks the agent to load relevant decisions, classify the decision impact, and report whether the work needs a ledger update, ADR update, or evidence backfill.

## Source Of Truth

Use this priority order when loading decision context:

1. User instructions in the current turn
2. Repo rules: `AGENTS.md`, `CLAUDE.md`, `.cursorrules`, `.cursor/rules/`
3. Decision ledger: `docs/decisions/index.md`
4. ADR files: `docs/decisions/ADR-*.md`
5. Durable design docs: `DESIGN.md` or equivalent
6. Spec docs when present
7. Planning docs when present
8. Archived change records when present
9. Recent git commits

Decision docs explain why. Specs explain what should change. Planning docs explain how work was broken down. Commits explain what actually changed. Tests and reviews explain what was verified. Code indexes, memory layers, and generated summaries are lookup aids, not the source of truth.

## Activation Points

Run a decision-context check:

- at the start of non-trivial repo work
- before architecture, ownership, integration, runtime, data, security, UI contract, automation, AI/LLM, or reporting changes
- before large planning or spec work
- before committing, based on staged files
- after archival or closeout work, to decide whether ledger or ADR evidence needs backfill

Skip the check for simple status queries, read-only inspection, pure verification reruns, low-risk formatting, typo-only edits, and test cleanup with no product meaning change.

## Gate Levels

### Level 0: No Decision Check Required

Use for typo fixes, small comments, formatting, non-semantic polish, pure test reruns, read-only status checks, and test cleanup with no product meaning change. Continue after normal repo rules.

### Level 1: Reminder Check

Use for ordinary UI copy, a single screen applying existing UI rules, single-tool internal flows, demo test data, component layout, and non-authoritative reports.

Load relevant decision summaries and report whether a `docs/decisions` update is needed.

### Level 2: Blocking Check

Use for architecture boundaries, cross-tool workflow boundaries, AI/OCR/LLM automation level, credentials, secrets, providers, attachments, PII, filesystem paths, sync APIs, webhooks, background jobs, authoritative exports, durable UI contracts, source-of-truth changes, and long-term product direction.

Do not proceed to commit until the check explicitly answers:

1. Which existing ADR or ledger rows are relevant?
2. Does this work comply with those decisions?
3. Does this work introduce a new decision?
4. If yes, is the update ledger-only or ADR-level?
5. Does archive, review, test, or commit evidence need backfill?

Blocking requires explicit judgment. It does not require a new ADR every time.

## Status Model

Keep three status dimensions separate:

- Decision status: whether the decision itself is currently valid
- Implementation status: whether the decision has been implemented
- Evidence status: whether enough proof exists for humans and agents to verify the state later

Do not collapse these into one field. An adopted ADR does not mean implementation is complete. A commit link does not mean evidence is complete. Pending evidence backfill does not mean the decision was not adopted.

### Decision Status Values

- `adopted`
- `superseded`
- `withdrawn`
- `partially valid`
- `legacy reference`

### Implementation Status Values

- `implemented`
- `partially implemented`
- `pending implementation`
- `defer until later evaluation`
- `no implementation needed`
- `superseded`

### Evidence Status Values

- `backfilled`
- `pending backfill`
- `pending generation`
- `not applicable`

## Bootstrap Behavior

If `docs/decisions/index.md` is missing:

- low-risk tasks: report that decision management is not initialized and continue with deterministic reads fallback
- high-risk tasks: strongly recommend bootstrap before proceeding, but do not hard-block by default unless user or repo rules require it

Do not create or overwrite decision files unless the user asks for setup or the active task explicitly includes decision-document maintenance. If templates are needed, adapt the repository's own conventions first.

## Query Procedure

At task start:

1. Infer product or subsystem scope from the user request and file paths.
2. Infer risk tags.
3. Load existing decision context from repo-local decision docs and relevant sources.
4. Output a concise decision context.

Before commit or closeout:

1. Inspect changed or staged files.
2. Infer products, subsystems, and risk tags again.
3. Load related decisions using the same source order.
4. Decide whether decision docs need updates.
5. For Level 2 work, stop if no decision check has been completed.

## Optional Tool Mapping

If the repo uses OpenSpec or Spectra, treat specs and archived changes as requirement and specification evidence.

If the repo uses planning docs such as Superpowers plans, treat them as planning context. They do not override decision docs, specs, or repo rules.

If the repo uses codebase-memory or another code index, treat it as a lookup cache. If it disagrees with repo-local decision docs, the repo-local docs win.

If the repo uses Workspace Catalog, use it to understand workspace and repo boundaries before loading decision context.

## Standard Output

Use this stable shape:

```text
Decision context:
- gate_level:
- scope:
- risk_tags:
- decision_refs:
- source_files:
- missing_sources:
- constraints:
- action:
- needs_ledger_update:
- needs_adr_update:
- needs_evidence_backfill:
- reason:
```

Keep summaries short but traceable. Use `decision_refs` for ADR IDs, ledger rows, spec IDs, or change IDs. Use `source_files` for files actually read. Use `missing_sources` for expected files or indexes that were unavailable. Open full ADRs only when a summary affects the current implementation or review.
