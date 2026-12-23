---
# qou-plof
$schema: bean/1.0.0
title: 'GAP: prove the B-banding of the gerbe of Hopf lifts over T(A) (prop:yekutieli-lifting)'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:46Z
updated_at: 2026-12-23T12:24:18Z
parent: qou-uisz
---

prop:yekutieli-lifting now assumes that the stack of Hopf lifts over T(A) from the jet prolongation is a gerbe banded by the sheaf B of quantum characteristic classes, and the proof is a sketch in that case. Missing: (a) local non-emptiness and local connectedness of the stack, (b) the identification of lift automorphisms with sections of B, (c) the identification of the Giraud class with κ_n. Check the downstream uses (qu-to-qou, descent-condition, brings-is-qou, cs-evaluation-faithfulness) still read correctly with the hypothesis.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-23T00:50Z claimed; the assumption is false for nonabelian G
Thread "Complete the universe chapter, blocks A–M", session_01Qmmkt4rWNKiWgFepCMM6CW. Branch `claude/tangent-torsor-lifts` (stacked on the branches of qou-jetg and qou-glgn).

- The kernel of TG -> G is Lie(G) with the adjoint action, so it is central only when that action is trivial: the banding hypothesis cannot be proved in general. The zero section splits TG -> G, so there is no obstruction class.
- Proved in Lean, standard axioms only: `exists_tangent_lift` (every 1-cocycle of G(O) lifts to TG(O), any sheaf of algebras O, any commutative Hopf algebra), `tower_map_bijective` and `tower_torsors_smooth` (on a smooth manifold the lift is unique up to isomorphism, at every level of the tower), from `SplitExtension.map_bijective`.
- Owner card open, 2026-12-23T00:25Z: restate prop:yekutieli-lifting as two theorems (recommended), keep only the general criterion, or keep the assumption.

2026-12-23: Lean finished on branch `claude/tangent-torsor-lifts` (`tower_torsor_lifting`). The passages that rested on the brane tower being a central extension are drafted there for the recommended option of the open card. Still to do after the answer: independent reading and litlfred's card for the pull request. `thm:qu-to-qou` still assumes the lifting condition for the brane tower; its items do not use that assumption, so it can be dropped in the same change if litlfred agrees.

2026-12-23T10:01Z: litlfred chose "Split it into two theorems" on the card (DR-2311). Issue https://github.com/litlfred/qou/issues/18236, branch `claude/tangent-torsor-lifts` at e1b423d5cc, up to date with main, Lean recompiled. Independent reading requested; the pull request waits for litlfred's card.

2026-12-23T10:45Z: branch `claude/tangent-torsor-lifts` at 232fa49d48, all checks clean, four independent readings pass (attestations committed). Card cmsg_01H9cBvdoT3vcjHkS7QAyTqgVX2xxQMiEUuQAsEjVzEfN3 asks litlfred to open and merge. Left open: `thm:qu-to-qou` assumes the lifting condition for the brane tower, which none of its items uses.

2026-12-23T11:35Z: approved (DR-2312); PR https://github.com/litlfred/qou/pull/18267 is open. Close when it merges.

2026-12-23: completed. PR https://github.com/litlfred/qou/pull/18267 merged; the false banding assumption is gone from the paper.
