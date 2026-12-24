---
# qou-hxg1
$schema: bean/1.0.0
title: 'Prove in Lean that the hexagon forces the even depth-one values of a Drinfeld associator'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - citation-lean
created_at: 2026-12-22T20:45:00Z
updated_at: 2026-12-22T20:34:20Z
parent: qou-pcit
---

`MathlibExt.AssociatorGammaRelations` states the depth-one hexagon condition `2 (2k)! z(2k) = -B_{2k} mu^{2k}` and cites it (Enriquez 2006, Drinfeld 1991). It is checked by a probe through degree 6 only. Derive it from `FormalBridgeA.IsAssociatorMod`: evaluate the hexagon at upper triangular two-by-two operators with diagonals x, -x, 0.

## Done when

For every associator modulo degree N and every k >= 1 with 2k + 1 < N, the coefficient of A^(2k-1) B is B_{2k} / (2 (2k)!) as a Lean theorem (no sorry, no new axioms).

Claimed 2026-12-22 by thread "Prove cited information and knot results in Lean" (lane R5-N7).

2026-12-22 20:35Z: proved, `DepthOneHexagon.depthOne_eq_bernoulli` and `isDepthOneHexagon`, standard axioms. Only inversion, the hexagon and the commuting case of the pentagon are used; group-likeness is not assumed. Waits for the owner card named in qou-hlr1. Patch: milestone-drain-2026-12-22/round5/hexagon.

Merged to main in PR 17695.

2026-12-22: merged to main in PR 17695.
