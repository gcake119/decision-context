# ADR-0001: Keep ADR Decisions Separate From Implementation Evidence

Date: 2026-07-02

Decision status: adopted

Implementation status: no implementation needed

Evidence status: backfilled

Scope: repo governance

Related ledger row: DEC-0001

Related evidence: example repository setup

## Context

AI agents can confuse decision records, specs, commits, tests, and generated summaries when a repository does not define their roles clearly.

## Decision

Use ADR-style decision records to explain why durable design decisions were made. Use commits, tests, reviews, specs, and archives as evidence for what changed and what was verified.

## Consequences

Agents must not treat a commit link as proof that a decision is still valid. Humans can review design history without reading every implementation diff.

## Alternatives Considered

Keeping all rationale only in commits was rejected because it is harder for humans and agents to discover later.

## Evidence

This example repository includes a decision ledger and ADR template.
