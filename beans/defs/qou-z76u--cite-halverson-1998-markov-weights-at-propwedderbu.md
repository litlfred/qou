---
# qou-z76u
$schema: bean/1.0.0
title: 'Cite [halverson-1998-markov-weights] at prop:wedderburn-weight-canonical'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:34:08Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-mub3
---

Drop this id from the canonical-weight block's cites[] — the type-A weight is supplied by the wenzl/jones entries already in the array — or replace it there with the type-A source that actually carries the hook-content formula.

**From the source**
- Abstract + Introduction, p. 1 — Weights of the Geck–Lambropoulou Markov trace at the minimal idempotents of the type-B and type-D Hecke algebras, expressed as a product of Schur functions and indexed by PAIRS of Young diagrams.
  Use here: Usable only if the corpus ever needs type-B/D Markov weights; it does not supply the type-A single-partition weight the two citing blocks assert.

Source: `library/arxiv-math-9806163v1/9806163v1.pdf` (`halverson-1998-markov-weights`)
Relevance: **tangential** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

DONE 2026-11-15: already fixed on main 0d4e4a005e. halverson-1998-markov-weights is cited by no .ts block any more. Also: library/arxiv-math-9806163v1 is by R.C. Orellana, not Halverson.
