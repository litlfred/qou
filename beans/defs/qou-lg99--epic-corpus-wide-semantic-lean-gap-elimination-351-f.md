---
# qou-lg99
$schema: bean/1.0.0
title: 'Epic: Corpus-Wide Semantic Lean Gap Elimination (351 flagged provable blocks + 5 conjecture refs across LG-1..LG-8)'
status: completed
type: epic
priority: high
created_at: 2026-11-19T19:55:00Z
updated_at: 2026-12-15T12:50:00Z
parent: qou-rtxm
---

Eliminate all semantic Lean gaps across the 741 wired provable blocks (312 tiny <=30L scalar/projection stubs, 78 ContextClass wrappers where Mathlib provides native structures, 16 OpaquePropField carriers) plus the 5 conjectures missing `lean.ref`, verified via `lean-verify.sh` / `lean-direct-cone.sh -B`, `lean-vacuity-axiom-audit.ts`, and blind 3-way Round-Trip Auditing (`RT-1`, `RT-2`, `RT-3`).

## 2026-12-15 — all eight children closed as drained (owner tap 12:42Z); ~12 leftovers moved to the Hecke-core and geometry lanes, listed on each child.
