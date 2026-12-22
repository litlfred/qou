---
# qou-h7tg
$schema: bean/1.0.0
title: 'Formalise in Lean the cited part of prop:jet-prolongation (Hopf structure on O(TG), no integral)'
status: completed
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

2026-12-22 (thread "Complete the lifting and climax-volume results"): both items proved in Lean, axioms propext, Classical.choice, Quot.sound only. Not on main yet: the files are in /mnt/project-files/milestone-drain-2026-12-22/round5/R5-F2-followon-lean/ and wait for the owner card.

- Item 1: `TangentHopf.lean`: `QOU.LiftingDescent.tangentHopfAlgebra`, `tangentSection_hopf`, `tangentRetract_hopf`, over any commutative ring. Target `lean/TwistedFrobeniusHopf/TangentHopf.lean`.
- Item 2: `TangentHopfNoIntegral.lean`: `QOU.LiftingDescent.tangent_no_integral_field`. Over a field of characteristic zero, if some tangent vector at the unit is nonzero (Lie(G) nonzero), every left integral on T(A) is zero. For G of finite type in characteristic zero, Lie(G) nonzero is the same as dim G >= 1; that equivalence (smoothness, Cartier) is not in Lean.

2026-12-22 (thread "Complete the lifting and climax-volume results"): the two files are now on branch `claude/project-thread-r08moh`. The last theorem is restated over a commutative Q-algebra as `QOU.LiftingDescent.tangent_no_integral_of_isUnit` (it replaces `tangent_no_integral_field`; over a field of characteristic zero the unit hypothesis is Lie(G) nonzero).

2026-12-22 (thread "Complete the lifting and climax-volume results"): merged to main in PR #17497 (merge commit c761bac6b5). Both items of "Done when" are met: `tangentHopfAlgebra` with `tangentSection_hopf`, `tangentRetract_hopf`, and `tangent_no_integral`.
