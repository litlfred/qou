---
# qou-ughx
$schema: bean/1.0.0
title: 'GAP: 9 Q0_FLIP witnesses have no scriptFile — the anchor migration cannot recompute them'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-28T20:09:36Z
updated_at: 2026-11-28T19:19:45Z
parent: qou-5vkl
---

- **Round 95 PR (`litlfred/qou#8505`)**: Formalized `AnchorScriptlessWitnessLedger`, `canonicalAnchorScriptlessWitnessLedger`, `anchor_scriptless_polarization`, and `anchor_scriptless_diff_sq` in `QOU.Foundations.CyclicShiftExploratoryWitnessAuditInteriorMaximumConeObstructionAnchorScriptlessWitnessPartitionSlugDriftDuplicateReconciliationDualCrystalProgressLogging` with 80-dps witness (`HEAD = 420a7c37f74e9880c86f0d911e737f7383abb435`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8505, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


## 2026-11-28T19:12Z — claimed (Stability drain, session https://claude.ai/code/session_01Qmmkt91SEt3Ws59KCeuxmR)


## 2026-11-28 — resolved on main (re-measured, session_01Qmmkt91SEt3Ws59KCeuxmR)
The 9 come from #5500's audit witness (693ce98a0d, 83 Q0_FLIP): a3/a4-precision-order-decomposition, binding-weight-markov-pinning, deltalambda-additive-signchanging-term, deltalambda-kappa-interface-residual-simplex, deuteron-naive-z-physical-but-does-not-close, deuteron_trefoil_qinvariant_closed_form, mu3-target-frame-robustness, theta_jet_gb_grading_probe. All 9 gained a top-level scriptFile in 8eafac7128 (2026-08-29), each resolving to exactly one live producer; Q0_FLIP on main is 0. q0_flip_runnability_triage.py crashed with TypeError on any non-empty Q0_FLIP list after 77b39c7d1f; PR #10124 fixes it. Re-run on #5500's witness: 82/83 runnable, 1 archived, 0 with no scriptFile. Complete on merge.


## 2026-11-28 — merged in PR #10124.
