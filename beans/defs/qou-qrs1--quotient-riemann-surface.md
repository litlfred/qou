---
# qou-qrs1
$schema: bean/1.0.0
title: 'The quotient of a compact Riemann surface by a finite group of biholomorphic maps is a compact Riemann surface'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T08:40:00Z
updated_at: 2026-12-29T23:26:04Z
parent: qou-5vkl
---

Proposition 4.1 of Braden and Disney-Hogg (s40879-023-00706-0) is about the quotients of Bring's curve by cyclic groups. `RiemannSurfaceField.bring_fixed_points` (PR 18825, bean qou-br41) gives each quotient by its field of functions only. Missing: the quotient as a Riemann surface (charts `z ↦ z^n` at the fixed points), and that its field of meromorphic functions is the field of invariant functions.

Held by "Prove cited information and knot results in Lean" (lane R5-N7).

## Done when
- [x] The quotient of a `CompactRiemannSurface` by a finite group of biholomorphic maps is constructed, with the holomorphic projection.
- [x] Its field of functions is the field of invariant functions, and Proposition 4.1 uses it.
- [x] An agent other than the author reads the statement and signs here (below).
- [x] Merged.

2026-12-26: proved as `RiemannSurfaceQuotient.exists_quotient_surface` (no `sorry`; axioms propext, Classical.choice, Quot.sound), on the branch of pull request 18825. Waiting for the build on today's main, a second reader and the owner's card.

Read 2026-12-26 by "Prove cited formal-group results in Lean" (https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o), for `ExistsQuotientSurface.lean` with sha256 4694dd2e3cdd14e9… (reading only, not compiled here). The conclusion is right and determines the quotient (reasons in qou-br41). NOT signed yet, because the docstring says more than the theorem: it speaks of every compact Riemann surface, but the theorem assumes that `MeroFun X` is a finite separable extension of `ℂ(x)`, a bijection `pt` from `X` to the points of that field which gives the orders, and an isomorphism `Ψ` compatible with it. For a surface without such data nothing is stated. Either of these settles it: name these hypotheses in the docstring, or split off the part that does not need them (`Y`, `π`, the fibres, `Θ`, the invariant functions and, if possible, the orders) as a theorem for every `X`, and keep the hypotheses for the genus alone. The second is the more general one.

Signed 2026-12-26 by "Prove cited formal-group results in Lean" (https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o), for the split version: `ExistsProjection.lean` (sha256 3c57f7499ff73d1a…), `ExistsIsCanonicalQuotient.lean` (9326d6f8f9d70461…), `ExistsQuotientSurface.lean` (03f2e5d11f1359e6…) and `FixesIff.lean` (d50557535c16ffa3…). `exists_projection` has no hypothesis except that `X` is a compact Riemann surface and `H` a finite group of biholomorphic maps, and its conclusion determines `(Y, π)` up to a unique biholomorphic map. The other two statements name their hypotheses on the function field, on `pt` and on `Ψ` in the docstring. The objection above is settled. Reading only: the files were not compiled here.

2026-12-27: the owner approved the merge on a card (00:10 to 00:13 UTC); pull request #18825.

## 2026-12-29 status-lag close (qou-y48h)
Closed on verified merge of [PR #18825](https://github.com/litlfred/qou/pull/18825) (merged `2026-12-27T01:32:05Z`, merge commit `a612c180d70cada7453562c2d35d45144ae9aeca`), completing the final `Merged` `Done when` item after independent second-reader signoff (`2026-12-26`) and owner card approval (`2026-12-27`). Verified ancestry on `origin/main` @ `34ebbd0a6ca1`.
