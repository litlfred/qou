---
# qou-geog
$schema: bean/1.0.0
title: 'Arctan (Cayley) chart: the Bring side, never done'
status: completed
type: task
priority: normal
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T11:50:00Z
parent: qou-geoc
---

Found: z = (1 + it)/(1 − it) turns multiplication on the circle into the arctan law, and the q-involution into t ↦ −t (`FormalProjectiveCayleyTower`, `CayleyBranchCuts`, `CayleyArgWrap`, `ArgLikeArg`). The chart lives on the U(1) fibre. Off it, the law fails by multiples of bc, which are functions on the Podleś sphere.
Both 2026-12-07 audits say the Bring side was not done. The chart keeps one ℤ₅ and the bar involution, and nothing else of the 12 + 12 split or S₅.
Next: pull the chart back along the degree-3 map near one ramified and one unramified pentagon centre, and compare the two.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

The pullback of the chart to Bring is written near both kinds of pentagon centre, or shown to add nothing.

## 2026-12-27, result (thread "Settle which Podleś sphere fits Bring")

**Verdict: written at both kinds of centre, and it adds something.** At a ramified centre Bring's own angle turns by z; at an unramified one by z², which is t ⊕ t. The order-5 rotation is tan² = 5 + 2√5 at the ramified centres and 5 − 2√5 at the unramified ones, so the chart sees the 12 + 12 split as √5 ↦ −√5. Lean: `arctan_fifth`, `tan_sq_factor`, `tan_sq_double`.

Read as a point of ℙ¹, the chart is the equator, which is the circle of classical points of the equatorial Podleś sphere. One closed curve on Bring covers it three times and cuts Bring into two genus-2 halves (exact, `bring_podles_family/cayley_on_bring.py`). The chart still carries nothing of S₅.

Full note: [2026-12-27-podles-family-bring-cayley-closed-traces.md](https://github.com/litlfred/qou/blob/claude/project-thread-tghqa0/docs/audits/2026-12-27-podles-family-bring-cayley-closed-traces.md) (branch `claude/project-thread-tghqa0`, PR #20624, issue #20623).
