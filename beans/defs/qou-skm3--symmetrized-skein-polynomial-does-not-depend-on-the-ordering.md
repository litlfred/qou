---
# qou-skm3
$schema: bean/1.0.0
title: "Prove that the symmetrized Skein polynomial does not depend on the order of the nucleons"
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-22T20:57:48Z
updated_at: 2026-12-22T21:02:29Z
parent: qou-a30t
---

`QOU.Archimedean.SkeinMultisetInvariant` assumes, one pair of configurations at a time, that the symmetrized Skein polynomial depends only on the numbers of protons and neutrons. The polynomial is a product over all pairs of a symmetric function of the two types, so this holds for every pair.

## Done when

The invariance is a theorem for all configurations with equal counts, and the class is removed.

Claimed 2026-12-22 by thread "Prove cited information and knot results in Lean" (lane R5-N7).

Proved: `skeinPolynomialSym_eq_of_count` (standard axioms); class removed. Patch in round5/skein-ordering; card follows once PR 17613 is merged.

Merged to main in PR 17695.

2026-12-22: merged to main in PR 17695.
