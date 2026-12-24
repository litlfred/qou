---
# qou-tnz4
$schema: bean/1.0.0
title: 'Čech / PL / smooth topology family'
status: in-progress
type: task
priority: high
tags:
    - transcendental
    - strangler

created_at: 2026-12-04T20:40:00Z
updated_at: 2026-12-24T01:38:58Z
parent: qou-tnz0
---

85 modules; nerves, cochains, PL moves to Core; single T3: Čech ≅ singular on a good cover.

Rules: qou-lean-rules §7e. Gate: transcendental-per-theorem. Don't edit other threads' open PRs.

## 2026-12-19 claim
Claimed by thread "Drain strangler umbrella shards". Starting with a census of transcendental-boundary crossings in the Čech/PL/smooth modules.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claim
Claimed by thread "Clear stalled milestone items, part 2". Census on current main first.

## 2026-12-22 first batch, not yet on main (session_01Qmmkt8g4fxNdSNvS5gDFek)
The algebra of CechPLComplex, CechEdgeSubdiv, CechSubdivMesh and CechGenus4Space moved to QOU/Core/Cech (SimplexPieces, EdgeSubdivMaps, SquaredLength) over an ordered commutative ring; CechGenus4Space now uses the general complex instead of its own copy. All 60 affected modules compile. PR waits on the owner's card. Largest left: SmoothVectorFields 27, PLDeltaMove 22, CechChernGoodCoverLift 20, PLMoveVertexNear 20, PLRegularProjection 18, CechSubdivCover 18, PLParamSample 17, PLC1Bridge 17, PLAlexander 17. LocalCocycleTransport is on PR 16069.

2026-12-22: first batch is in PR #17495 (issue #17494), checks green; waits on the owner's merge card.

2026-12-22: second batch on branch claude/polygon-link-algebra-2026-12-22 (commit 1ee37ac179), no PR until the owner's card is answered. Corner, triangle and projection algebra of polygonal links over ordered commutative rings; strand-polygon and re-indexing lemmas out of the transcendental folder; 26 chain modules removed. 125 dependents compile, 14 ratchets clean, KG check passes. Next: PLDeltaMove, PLParamSample, PLC1Bridge, PLAlexander, SmoothVectorFields; PLListPolygon, PLCollinear and PLMoveVertex still over the reals.

2026-12-22: PR 17629 (polygon-link algebra) open, owner approved merging, handed to the merge steward. Next batch on claude/pl-smooth-algebra-2026-12-22, head 08f3ff3e9d: PolygonSample, ClosingEdge, AlexanderTrack, and bracketPart_eq_zero in QOU.Core.LieDerivativeComplex; waiting for the owner's card. SmoothVectorFields: the remaining statements are about smooth functions by definition and stay.

## 2026-12-22 third batch open
PR 17663 (issue 17662), stacked on PR 17629; owner tap 21:24Z, merge when checks pass.

## 2026-12-22 second batch merged
PR 17629 is on main. The third batch, PR 17663, is with the merge steward.

2026-12-22: third batch, PR #17663, is on main. Left: PLListPolygon, PLCollinear, PLMoveVertex and PLC1Bridge are still over the reals.

2026-12-23: PR 18175 (edge systems and connected sums over ordered commutative rings; owner tap 09:08Z, merge when checks pass) is with the merge steward; it merges after PR 18180, with four one-line fixes `EdgeSystem` -> `EdgeSystem ℝ` in PL/Markov. Still over ℝ: rest of PLListPolygon, PLCollinear, PLMoveVertex, PLC1Bridge.

2026-12-23: next batch over linearly ordered commutative rings, branch `claude/pl-list-polygon-ring-2026-12-23` (local, on top of PRs 18180, 18229 and 18175): PLListPolygon, PLCollinear, PLMoveVertex, PLSubdivide, PLAffineEquivariance, Topology/PL/InsertAll, MoveVertexAt, GenBraid/Refine, and the general lemmas of FanDrop and GenBraid/LiftedWindow. All dependent modules compile. Inserting a point strictly inside an edge asks `NoZeroSMulDivisors`. The pull request waits for litlfred's card. Candidates after it: ConnectedSum/Tangle, ConnectedSum/TriangleHost, Markov/Cut (no division in them). ConnectedSum/Triangle, ConnectedSum/Loosen and Markov/Induction divide.

2026-12-23: the list-polygon batch is PR 18269 (draft, stacked on 18175); owner card tapped 11:33:41Z, "Open, merge when checks pass".

2026-12-23: correction to the candidate list. `ConnectedSum/Tangle` stays over the reals for the reason its docstring gives: a number between two scalars must be a convex combination of them, which is division. `Markov/Cut` (PR 18180, not merged yet) is the real candidate. Its only division is in `mem_triangle`, and only in one direction. Over any ordered commutative ring a point of the convex hull of `a, b, c` has nonnegative barycentric coordinates with sum 1. The converse fails: over `Z[1/7]`, modulo 2 every step `t x + (1 - t) y` is `x` or `y`, so `(3, 3, 1)/7` is never reached from the vertices. With a half in the ring the converse holds: two of the weights are at most 1/2, and `(1 - b - c, b, c)` is the midpoint of `(1 - 2b, 2b, 0)` and `(1 - 2c, 0, 2c)`. The uses of the converse in `Cut` looked avoidable with `convexHull_min`; not checked in Lean. Start after 18180 is on main, and agree it with its thread.

2026-12-23: PR 18422 (linking number of any two polygons, Hopf link, triangle cuts, Markov moves) and PR 18446 (the braid word of a closed braid: any two cuts, an inserted half-plane and a vertex move) are over linearly ordered commutative rings; they merge after 18175, 18220 and 18269. `Topology/PL/FractionOrder` orders the fraction field, so a statement about signs proved over ordered fields transfers to such a ring. Still over the reals: `Markov/*` after `Moves` and `Cut`, `Skein/*`, `ConnectedSum/{Tangle,Triangle,TriangleHost,Loosen}`: they choose thickenings or divide.

## 2026-12-23 state
18175, 18220 and 18269 merged. 18422 with the merge steward. 18446 (word layer over ordered commutative rings) has 14 base-ring crossings: helper files over an ordered field, used through the fraction field. Owner card open: admit them tied to this bean, or rewrite without division. Keep this bean open until those files drain.

## 2026-12-23 PR 18446 admitted
18422 merged. Owner card tap 21:53Z, "Allow the 14 files": the Angular*/Sector* helper files over an ordered field are in base-ring-exceptions.json, tied to this bean; they still have to drain (restate without division). PR 18446 is with the merge steward.

2026-12-24: PR 18446 merged (951b39e92f). The owner allowed the 14 helper files that assume an ordered field (card, 2026-12-23). This bean stays open until they are restated over an ordered commutative ring.

2026-12-24 correction (thread Clear stalled milestone items, part 2): the 14 helper files of PR #18446 keep the ordered field. The point where two strands meet is a quotient of scalars, so they need division; their results are already stated over ordered commutative rings in WordOverRing.lean. They are not waiting to be restated.
