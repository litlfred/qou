---
# qou-63xn
$schema: bean/1.0.0
title: Formalise in Lean the cited result prop:milnor-total-curvature-bridge (provedIn milnor1950)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-23T03:32:44Z
parent: qou-pcit
---

Block `prop:milnor-total-curvature-bridge` (folio/quantum-observable-universe/mass-theory/milnor-total-curvature-bridge.ts) is provedIn `milnor1950` (§3–§4, Thm. 3.3 and Cor.). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-63xn"]`.

The block has no lean.ref yet.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

- (relayed by drain manager) 2026-12-20 qou-63xn (Milnor bridge): Fenchel κ ≥ 2π for closed polygons in PR #16355 (with steward); Crofton κ ≥ 2πμ in draft PR #16450 (independent review PASS; owner strangler admit pending). Statement stays cited: μ ≥ b(L), smooth curves, links, upper bound.

- 2026-12-22: qou-x4wf (same block, same source) scrapped as a duplicate of this bean.

## 2026-12-22: claimed by thread "Fix the unit behind the linear spectral measure"
Size: merged #16355 and #16450 give κ ≥ 2πμ for closed polygons. Closing the block as stated (inf over smooth representatives = 2π·b(L), for links) needs bridge number, smooth closed curves with curvature, and Milnor's flattening upper bound. Mathlib has none of these, so the layer is estimated at several thousand lines. The plan is the polygon sub-steps first.
- 2026-12-22: branch claude/milnor-unknot-sharp-1797954126 adds QOU/Transcendental/Knot/MilnorTriangleSharp(.lean, /IsLeastTwoPi.lean): cycCurv_triangle (any triangle has total curvature 2π) and isLeast_two_pi (2π is the least total curvature over closed polygons). This is the b = 1 polygon case. Lean-direct exit 0, ratchet clean, KG PASS. The PR waits on an owner card.
- 2026-12-22: Lean for the sharp Milnor bound (cycCurv_triangle, isLeast_two_pi) in draft PR https://github.com/litlfred/qou/pull/17513 (issue #17473), opened on owner card; with the merge steward.
- 2026-12-22: #17513 merged 20:45Z (b = 1 polygon case: cycCurv_triangle, isLeast_two_pi). Claim released, back to todo: the link case (bridge number, smooth curves, Milnor flattening) remains, several thousand lines.


## 2026-12-23, backlog lane 2 (evening)

The statement of prop:milnor-total-curvature-bridge is proved in Lean on branch lane2-wave9 (beacb05ac4): QOU.Transcendental.Knot.MilnorSmooth.milnor_bridge_three, both bounds, for tame links in R^3 with any number of components (milnor_bridge: any finite-dimensional real inner product space). Axioms propext, Classical.choice, Quot.sound. Not on main: waits for an independent reading and the owner's card.


## 2026-12-23, backlog lane 2 (evening)

PR 17877 merged into main 2026-12-23T03:24Z (fc83e4a171). On main: `QOU.Transcendental.Knot.MilnorSmooth.milnor_bridge_three`, both bounds, for tame links with any number of components; the block's lean.ref points at it. Independent reading done, owner cards of 2026-12-22 and 2026-12-23 (DR-1850).
