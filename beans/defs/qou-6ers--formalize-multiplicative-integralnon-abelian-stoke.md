---
# qou-6ers
$schema: bean/1.0.0
title: Formalize multiplicative-integral/non-abelian Stokes for tm_transient_localisation
status: completed
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-21T18:18:35Z
updated_at: 2026-12-23T00:49:00Z
parent: qou-c8p8
---



## Round 58 Progress (lane-e667)
- **PR:** https://github.com/litlfred/qou/pull/8276 (`1909a7bd3bec6ebbdc594cc42f836c8a59fb6451`)
- **Module:** `QOU.Foundations.IsotypicBlockSpolyLaurentHolonomy` (`folio/quantum-observable-universe/lean/QOU/Foundations/IsotypicBlockSpolyLaurentHolonomy.lean`), wired into `QOU.lean`.
- **Theorem:** `flat_plaquette_holonomy_eq_one_and_gauge_invariant` — proves non-abelian multiplicative plaquette holonomy collapse `((hBot · hRight) · hTopInv) · hLeftInv = 1` under flat curvature `hBot · hRight = hLeft · hTop` and basepoint gauge conjugation invariance over a general non-commutative associative monoid `AssocMonoidCarrier G`, verified on `SU(2)` matrices at 80 dps in `isotypic-block-spoly-laurent-holonomy.witness.json`.
- **Status:** Kept at `in-progress` pending Merge Manager merge and full dependency verification.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

2026-12-22 (thread "Complete the lifting and climax-volume results"): `MathlibExt/GridNonabelianStokes.lean` on branch `claude/project-thread-r08moh` proves the lattice form of non-abelian Stokes in any group, with no hypothesis: the holonomy around an m x n grid is the ordered product of the cell holonomies carried to the origin (`GridStokes.boundary_eq_surface`); flat cells give trivial boundary; in a commutative group it is the plain product (`boundary_eq_prod`). The earlier grid lemmas in YekutieliIntegration.lean cover only pure-gauge edges. Open: the continuum limit, still assumed in the class `NonAbelianStokes`. Not claimed; status unchanged.

_2026-12-22T22:46:32Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

The non-abelian Stokes theorem for a smooth surface is proved in Lean (issue #17720; waits for an owner card; patch `open-conjectures-lane/five-general-results.patch` in the project files).

- `SurfaceStokes.stokes_surface`: a C^1 1-form on an open set of a real normed space, values in a real Banach algebra, a C^2 surface: the boundary holonomy is the parallel transport of the row integrals of the carried curvature F = d alpha + 1/2 [alpha, alpha].
- `SurfaceStokes.stokes`: the same on the unit square, derivatives only within the closed square.
- `SurfaceStokes.tendsto_orderedProd_boundary`: the holonomy is the limit of ordered products over strips.
- `SurfaceStokes.boundary_eq_one`: zero curvature gives trivial holonomy.

Open: piecewise smooth surfaces, forms on manifolds. The class `NonAbelianStokes` still assumes the identity for every form and every map, smooth or not; restating it for smooth data is a separate change.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

On main through PR #17790 (merged 2026-12-23 00:20 UTC, merge commit c57bf30b20, issue #17720, DR-1917): the non-abelian Stokes theorem for smooth surfaces, `QOU/Transcendental/MathlibExt/SurfaceStokes.lean`. Left: the class `NonAbelianStokes` assumes the identity for every form and map, smooth or not; restate it for smooth data and give the instance.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

The class `NonAbelianStokes` is restated for smooth data and has the instance `banachStokes` for the units of a real Banach algebra, with the error of the ordered product at most M^2 exp(2M)/n (issue #17866). Waits on an owner card.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Closed with evidence (re-measured on main 2026-12-24): the class `NonAbelianStokes` in folio/quantum-observable-universe/lean/MathlibExt/NonAbelianStokes.lean:217 now asks for the identity only on smooth data (`stokes : ∀ α σ, IsSmoothCell α σ → …`), and it has the instance `banachStokes` for the units of a real Banach algebra in QOU/Transcendental/MathlibExt/StokesInstance.lean:119 (merged with PR #18405). That was the remaining item.
