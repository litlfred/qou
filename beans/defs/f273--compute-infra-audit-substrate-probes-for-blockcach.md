---
# f273
$schema: bean/1.0.0
title: 'Compute infra: audit substrate probes for BlockCache/LaurentQ wiring + slow sympy simplify/cancel hotspots (compute-audit)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-06-28T06:54:32Z
updated_at: 2026-11-29T10:08:23Z
parent: qou-5vkl
---


**2026-06-28:** Audit done — docs/audits/2026-06-28-substrate-probe-compute-audit.md. Findings: (1) 7 probes duplicate Young machinery → z3a2; (2) sp.simplify hotspots in lever1_lw_depth2 (6) + lever1_qinvolution (5) → simplify→cancel (queued); (3) BlockCache/LaurentQ N/A to this pure-sympy probe family (relevant to pyhecke producers — separate sub-scope, deferred).



**2026-06-28 applied:** simplify→cancel done on both hotspots — lever1_lw_depth2 (migrated to young_qdim + 6 simplify→cancel) + lever1_qinvolution (5 simplify→cancel); both re-run allPassed/verdict IDENTICAL.

- **Round 94 PR (`litlfred/qou#8500`)**: Formalized `SubstrateProbeCancelHotspotLedger`, `canonicalSubstrateProbeCancelHotspotLedger`, `substrate_cancel_two_square_composition`, and `round_ninety_four_joint_certificate` in `QOU.Foundations.LeafOleanConeBatchingDeferredStructuralCleanupSiblingVerificationClassificationFamilyChainErrorPartitionSubstrateProbeCancelHotspot` with 80-dps witness (`HEAD = 37841388326f8fad43c7ffaa9f1c59e901153736`).



## 2026-11-29 — closed by the Stability drain (landed)
Evidence (checked on main 84c93f9fc): Audit doc docs/audits/2026-06-28-substrate-probe-compute-audit.md exists. computations/substrate/lever1_lw_depth2_recurrence_test.py and lever1_qinvolution_kernel_test.py now have 0 sp.simplify. The deferred BlockCache sub-scope for pyhecke producers is not done. #8500 closed unmerged.
Session: https://claude.ai/code/session_01Qmmkt8PtLJPsYmWHkqQQp4
