---
# qou-hxin
$schema: bean/1.0.0
title: Royden decomposition D = D0 + HD and HD/R = reduced l2 cohomology for infinite networks
status: todo
type: task
created_at: 2026-11-29T18:05:00Z
updated_at: 2026-12-15T12:40:00Z
parent: qou-tpzf
---

Finite-level version is proved (`MathlibExt/Electrical/Harmonic.lean`: royden_split, royden_orthogonal, dirichlet_principle, solutions_affine). The infinite statements are not: D = D0 (+) HD (Royden 1952; Soardi, Potential Theory on Infinite Networks, LNM 1590, Ch. III), free current = wired current + HD projection, free = wired iff HD = constants (Lyons-Peres, Probability on Trees and Networks, Ch. 9), and for bounded degree HD/R = reduced l2-cohomology in degree 1. These need l2 / energy-closure, i.e. a completion; decide whether to formalise over R (archimedean) or to state them as cut-valued statements on exhaustions over Q.
## Done when
A decision recorded on the base (R vs Q-cuts), and the free = wired iff HD = constants equivalence stated in Lean with a cited sorry or proved.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).
