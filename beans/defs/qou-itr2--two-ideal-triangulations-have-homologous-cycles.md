---
# qou-itr2
$schema: bean/1.0.0
title: 'Two ideal triangulations of a cusped hyperbolic 3-manifold have homologous cycles, so both compute the volume of every representation'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-27T02:55:00Z
updated_at: 2026-12-27T02:55:00Z
parent: qou-pcit
---

Follow-up to qou-itri. Claimed by "Prove cited information and knot results in Lean". Source: francaviglia2003 (math/0305275), section "Volume of representations": the volume of a representation that is not the holonomy does not depend on the ideal triangulation.

On main: `sum_iVol_eq_of_homologous` (homologous cycles of ideal simplices modulo the group give the same volume for every representation). Missing: the cycles of two ideal triangulations of the same manifold are homologous, up to one sign.

Not claimed: manifolds with cusps that are not hyperbolic.

## Done when
- [ ] The theorem compiles without `sorry` or new axioms.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statement against the source and signs here.
