---
# qou-gmts
$schema: bean/1.0.0
title: 'GAP: A3PrecisionOrderSeparation runs norm_num on measured AME literals'
status: completed
type: task
priority: normal
created_at: 2026-12-04T07:53:56Z
updated_at: 2026-12-14T23:49:42Z
parent: qou-trd0
---

Breaks no-measured-values-in-proofs. Move comparison to a probe, keep bounded_order_term_le. 28 Lean files carry measured-looking literals (untriaged). Needs owner consent. Report F.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main @ba19585. folio/quantum-observable-universe/lean/QOU/MassTheory/A3PrecisionOrderSeparation.lean now holds only the generic bounded_order_term_le over a linearly ordered field; the four norm_num theorems over measured literals were retired on 2026-12-04 (owner card "All 7 fixes") to fsh-guts/retired-decls/2026-12-04-gg-red-team/, bin commit e9772f65b, and the comparison lives in computations/deltalambda/a3_precision_order_decomposition_probe.py. The file's header names this bean.
