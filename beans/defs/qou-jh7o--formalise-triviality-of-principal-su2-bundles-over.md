---
# qou-jh7o
$schema: bean/1.0.0
title: 'Formalise triviality of principal SU(2)-bundles over S^2 (lem:mi-sw-abelianisation-cartan item 1)'
status: completed
type: task
priority: normal
tags:
    - lean
    - formalise-now
created_at: 2026-12-11T20:22:55Z
updated_at: 2026-12-22T22:27:00Z
parent: qou-rtxm
---

Owner ruling 2026-12-11 (formalise now). lem:mi-sw-abelianisation-cartan items 2-3 are formalised on sl2-valued forms (QOU.ArchimedeanUniverse.mi_sw_cartan_reduction_sl2 in folio/quantum-observable-universe/lean/QOU/MassTheory/mi_sw_cartan_reduction.lean). Remaining gap: item 1, every principal SU(2)-bundle over S^2 = P^1(C) is trivial because pi_1(SU(2)) = 0 (clutching classification). Mathlib has no principal-bundle classification; needs fibre-bundle clutching infrastructure. Also open: A^0 purely imaginary when A comes from su(2).

- 2026-12-22 claimed by thread "Work the backlog, lane 3 of 3 (evening)": Lean for item 1. Plan: a principal bundle over a square has a section (cell by cell), a map from the circle to SU(2) = S^3 extends over the disc, so the two hemisphere sections glue to a global section over S^2. No PR before an owner card.

- 2026-12-22 (lane 3): item 1 proved, sorry-free, standard axioms: `PrincipalBundle.trivial_of_group_sphere` (`lean/QOU/Transcendental/MathlibExt/PrincipalBundle/`): over P^1(C) = OnePoint C every principal G-bundle has a global section and is trivial, for G homeomorphic to a unit sphere in dimension > 2 (SU(2) = S^3). New block `prop:su2-bundle-sphere-trivial`. A^0 purely imaginary is `mi_sw_cartan_weight_split`. Continuous category only; smoothing a continuous section is not formalised. The SU(2) matrix version also compiled (copy SU2BundleOverSphere.lean in the project files) but the matrix ratchet keeps it out. Waits for the owner card; close after the merge.

- 2026-12-22 (lane 3): in PR #17443 (owner card "Open the PR", DR-1894). Close after the merge.

- 2026-12-22T22:19:36Z: merged in PR #17443 (38b616907a). Closed by thread "Work the backlog, lane 3 of 3 (evening)".
