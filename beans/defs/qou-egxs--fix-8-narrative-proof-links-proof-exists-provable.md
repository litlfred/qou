---
# qou-egxs
$schema: bean/1.0.0
title: Fix 8 narrative-proof links (proof exists, provable not linked)
status: completed
type: task
priority: high
tags:
    - narrative-proof
created_at: 2026-11-29T14:51:22Z
updated_at: 2026-12-19T02:20:16Z
parent: qou-uisz
---

prop:a-8-partition-function-identity has prf:a8-partition-function-identity under a different stem: add it to proofs[]. Seven provables are named only in uses[] of an unrelated proof block (see report.md 'link fix' rows): confirm each has no proof of its own and move it to the write list, or link the right proof.

_2026-12-07T13:32:01Z_ — Claimed by claude/proof-exposition-lpep-2026-12-07 — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-19 — completed (thread "Drain work items on epics")
PR #12884 (merged 2026-12-07) links prf:a8-partition-function-identity from prop:a-8-partition-function-identity. The other seven 'link fix' rows were checked: they are dependencies of unrelated proofs, not proofs, so they stay on the write list. Nothing left to link.
