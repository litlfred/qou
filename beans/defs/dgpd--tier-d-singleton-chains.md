---
# dgpd
$schema: bean/1.0.0
title: 'Tier D: singleton chains — per-compute authoring (the bulk)'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-18T21:00:00Z
updated_at: 2026-12-03T13:30:00Z
parent: dgap
---

Parent dgap. 1233 production witnesses, each with its own producer. This is the irreducible
bulk and it does NOT parallelise mechanically: a chain is only honest if its author
understands that specific compute.

Suggested sequencing: by domain cluster (qbeta/, deltalambda/, alpha_em/, substrate/), each
taken by an agent already loaded on that domain, rather than by a single sweep. List a tier:
  python3 computations/audits/derivation_gap_categorize.py --tier D-singleton

ANTI-LAUNDERING: do not author a chain for compute you have not read. A chain asserting a
trust_basis it cannot support is worse than no chain — it converts an honest gap into a false
claim of provenance.


## 2026-12-03 — re-parented (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `qou-trd0` -> `dgap`. This bean's own body says "Parent dgap", and `dgap` (the derivation-chain drain feature) is its tier programme; a task under a feature is a legal parent. No content change.
