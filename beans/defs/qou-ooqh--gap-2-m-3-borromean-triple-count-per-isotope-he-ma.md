---
# qou-ooqh
$schema: bean/1.0.0
title: 'GAP-2: M_3 Borromean-triple count per isotope (⁴He magic surplus)'
status: scrapped
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-11T23:11:26Z
updated_at: 2026-12-15T12:56:45Z
parent: qou-v2om
blocked_by:
    - qou-lzoh
---


## Reference

Gap map + anti-fit checkpoint: [`docs/workplans/2026-07-11-mnk-derivation-gaps.md`](../docs/workplans/2026-07-11-mnk-derivation-gaps.md). Parent: `qou-v0yw` (M_n(K) closure, ungated 2026-07-11 via #3607). Coordinate with #3545/#3585/#3588/#3549/#3548 before solo compute.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-12 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Progress Update (Round 91 — lane-cf11)
- Formalized in `folio/quantum-observable-universe/lean/QOU/QBeta/HookEvenMomentAndBorromeanTripleBrick.lean` with 80-dps probe `computations/probes/hook_even_moment_and_borromean_triple_brick_probe.py` and witness `computations/probes/hook-even-moment-and-borromean-triple-brick.witness.json`.
- PR: https://github.com/litlfred/qou/pull/8343 (`feat/qou-b9cj-ogrk-ohaz-omr7-ooqh-po72`, HEAD `8c185bc247a4dfba4e6316715175039c0defb340`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8343, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). Batch PR #8343 closed unmerged; M_3 count per isotope not on main. Grouped under Theme B (bond saturation, surface and cluster binding).


## 2026-12-15 — milestone drain round 2, manager call (thread "Probe lattice stiffness and anisotropy")
Scrapped (not deleted). Evidence it drives no production number: its object is not in the import closure of the production producers (lipkin_nogami_shared_core_qbeta_qalpha_probe.py arm_4 and mass_table_comprehensive.py, 69 modules, main 129211883; matches are comments only), no folio block or Lean file on main cites this bean, and its only work was a batch PR closed unmerged on the owner's 2026-11-20 / 2026-11-29 triage. Batch PR #8343. Card C2 option A (manager call).
