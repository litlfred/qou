---
# qou-9w1u
$schema: bean/1.0.0
title: 'Formalize-first: state the per-loop measure invariant that BOTH L=1 and L=2 terms must satisfy'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-14T02:13:47Z
updated_at: 2026-12-15T05:30:00Z
parent: qou-10v9
---

## Round 84 Progress (`litlfred/qou#8309`)
- **Lean 4.24.0 Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/GSWZModuleHarnessAndKerovMomentStructuresBrick.lean` (`0` `sorry`, `0` `axiom`, `0` warnings; `0` CRITICAL, `0` major, `0` advisory across all 7 static audits).
- **80-dps Probe & Witness**: `computations/probes/gswz_module_harness_and_kerov_moment_structures_brick_probe.py` & `computations/probes/gswz-module-harness-and-kerov-moment-structures-brick.witness.json` (`scriptCommitSha = 843d4ad40be5ebf362ac9c1f33db1be9d81b604b`, HEAD `701af74a55bd4d1ae870ab66bcadecbda5438362`, `allPassed = true`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8309, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
`QOU/QBeta/GSWZModuleHarnessAndKerovMomentStructuresBrick.lean` was never merged (its batch PR closed), so it is not on main; the claim above does not hold for main. The invariant is still unstated in Lean.
