---
# qou-plof
$schema: bean/1.0.0
title: 'GAP: prove the B-banding of the gerbe of Hopf lifts over T(A) (prop:yekutieli-lifting)'
status: in-progress
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:46Z
updated_at: 2026-11-29T16:33:46Z
parent: qou-uisz
---

prop:yekutieli-lifting now assumes that the stack of Hopf lifts over T(A) from the jet prolongation is a gerbe banded by the sheaf B of quantum characteristic classes, and the proof is a sketch in that case. Missing: (a) local non-emptiness and local connectedness of the stack, (b) the identification of lift automorphisms with sections of B, (c) the identification of the Giraud class with κ_n. Check the downstream uses (qu-to-qou, descent-condition, brings-is-qou, cs-evaluation-faithfulness) still read correctly with the hypothesis.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-23T00:50Z claimed; the assumption is false for nonabelian G
Thread "Complete the universe chapter, blocks A–M", session_01Qmmkt4rWNKiWgFepCMM6CW. Branch `claude/tangent-torsor-lifts` (stacked on the branches of qou-jetg and qou-glgn).

- The kernel of TG -> G is Lie(G) with the adjoint action, so it is central only when that action is trivial: the banding hypothesis cannot be proved in general. The zero section splits TG -> G, so there is no obstruction class.
- Proved in Lean, standard axioms only: `exists_tangent_lift` (every 1-cocycle of G(O) lifts to TG(O), any sheaf of algebras O, any commutative Hopf algebra), `tower_map_bijective` and `tower_torsors_smooth` (on a smooth manifold the lift is unique up to isomorphism, at every level of the tower), from `SplitExtension.map_bijective`.
- Owner card open, 2026-12-23T00:25Z: restate prop:yekutieli-lifting as two theorems (recommended), keep only the general criterion, or keep the assumption.
