---
$schema: bean/1.0.0
title: 'Prove the Cauchy decomposition of three-quark spin and flavour'
status: in-progress
type: task
priority: normal
created_at: 2026-12-23T20:28:22Z
updated_at: 2026-12-23T20:28:22Z
parent: qou-pcit
---
Issue #18512. Item 7 of eightfold-open-problems cites the Cauchy decomposition. PROVED in Lean for every n and all modules over a commutative ring with n! a unit (BraidKnotOctonion/TensorPowerCauchy.lean), with ranks (WeylModuleSeparatedRing.lean) and the splitting of H_n(q) for every unit q with [2],...,[n] units (HeckeSemisimpleCriterion.lean, condition on q^2-1 dropped). On branch local/cauchy, stacked on qou-mmcr and qou-tlrt; patches in round5/cauchy. Remaining: text (needs owner's card), then merge.
