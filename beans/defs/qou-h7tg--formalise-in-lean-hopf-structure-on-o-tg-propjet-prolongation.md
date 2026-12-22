---
# qou-h7tg
$schema: bean/1.0.0
title: 'Formalise in Lean the cited part of prop:jet-prolongation (Hopf structure on O(TG), no integral)'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T16:45:00Z
updated_at: 2026-12-22T16:45:00Z
parent: qou-pcit
---

Cited in `prop:jet-prolongation` (demazuregabriel1980, sweedler1969). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". The proved part is `QOU.LiftingDescent.jet_prolongation_proved_part`.

## Done when

1. For a commutative Hopf algebra A over a commutative ring, `SymmetricAlgebra A Ω[A⁄R]` carries a Hopf structure for which `tangentSection` and `tangentRetract` are Hopf maps.
2. For dim G ≥ 1 in characteristic zero, O(TG) has no nonzero left integral.

Both in Lean without sorry or new axioms, or the owner rules the citation sufficient.

2026-12-22: claimed by thread "Complete the lifting and climax-volume results".
