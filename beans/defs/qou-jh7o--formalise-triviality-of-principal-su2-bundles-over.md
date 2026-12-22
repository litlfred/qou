---
# qou-jh7o
$schema: bean/1.0.0
title: 'Formalise triviality of principal SU(2)-bundles over S^2 (lem:mi-sw-abelianisation-cartan item 1)'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - formalise-now
created_at: 2026-12-11T20:22:55Z
updated_at: 2026-12-14T23:39:15Z
parent: qou-rtxm
---

Owner ruling 2026-12-11 (formalise now). lem:mi-sw-abelianisation-cartan items 2-3 are formalised on sl2-valued forms (QOU.ArchimedeanUniverse.mi_sw_cartan_reduction_sl2 in folio/quantum-observable-universe/lean/QOU/MassTheory/mi_sw_cartan_reduction.lean). Remaining gap: item 1, every principal SU(2)-bundle over S^2 = P^1(C) is trivial because pi_1(SU(2)) = 0 (clutching classification). Mathlib has no principal-bundle classification; needs fibre-bundle clutching infrastructure. Also open: A^0 purely imaginary when A comes from su(2).

- 2026-12-22 claimed by thread "Work the backlog, lane 3 of 3 (evening)": Lean for item 1. Plan: a principal bundle over a square has a section (cell by cell), a map from the circle to SU(2) = S^3 extends over the disc, so the two hemisphere sections glue to a global section over S^2. No PR before an owner card.
