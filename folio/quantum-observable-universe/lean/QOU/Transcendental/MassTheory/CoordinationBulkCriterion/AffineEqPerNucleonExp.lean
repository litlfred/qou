import QOU.Core.CoordinationBulkCriterion
import QOU.Transcendental.MassTheory.SurfaceExponentIsDimension
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring

/-!
# `CoordinationBulkCriterion`, step 1 of 3: `affine_eq_perNucleonExp`

Split from `QOU.Transcendental.MassTheory.CoordinationBulkCriterion` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CoordinationBulkCriterion.lean`.

Archimedean step: T3 affine_eq_perNucleonExp
-/

set_option autoImplicit false

/-!
# QOU.Mass.CoordinationBulkCriterion — an edge set can supply a surface term only if it has a bulk

`QOU.Mass.SurfaceExponentIsDimension` rejected the production braid word's chain against the AME
chart: its coordination graph is a path, so its bond count is `A − 1` and its per-nucleon law is
the `p = 1` member of `B/A = a − b·A^(−p)`, which the data exclude. It left the sharpened
question — **what edge set could supply a surface term at all?**

This file answers the general form of that question, and the answer is not about amplitudes.

## Part 1 — every affine bond count is `p = 1`, so none of them is ever a surface term

An edge set whose bond count is affine in `A`,

    M(A) = α·A + β,

has per-nucleon binding `ε·M(A)/A = εα + εβ/A` **exactly** (`affine_perNucleon`) — the `p = 1`
member of the family, whatever `α` and `β` are (`affine_eq_perNucleonExp`). By
`perNucleonExp_exponent_inj` it therefore differs from **every** `p ≠ 1` law at some `A`
(`affine_ne_surfaceLaw`), provided `β ≠ 0` — i.e. provided the count is not exactly proportional
to `A`, in which case there is no correction at all.

Both coordination objects derived anywhere on `main` are affine, and this one theorem covers both:

* the production word's chain, `A − 1` bonds (`chain_is_affine`, at `α = 1, β = −1`);
* the deltahedron contact graph, `E = 3A − 6` by Euler (`deltahedron_is_affine`, at `α = 3,
  β = −6`).

So the obstruction is not that the chain is *one-dimensional* in particular. **Affineness alone
is enough**, and it is a property both derived candidates share.

## Part 2 — the criterion an edge set must satisfy, and why both candidates fail it

`CoordinationSurfaceDeficit.perNucleon_split` puts the whole `A`-dependence of the correction in
the surface **fraction** `A_surf/A`. Two things must hold at once for that fraction to carry a
genuine surface term:

    HasBulk A_surf  ↔  A_surf → ∞      (there IS a surface, and it grows)
                    ∧  A_surf/A → 0    (there IS an interior — a bulk)

Each clause alone is cheap; the conjunction is what has content. The two derived candidates fail
one clause each, for opposite reasons:

* **The chain has `A_surf = 2`**, a constant. It has an interior, but its surface does not grow,
  so the deficit is a fixed number of missing bonds spread over `A` nucleons — `1/A`, exponent 1
  (`boundedSurface_not_hasBulk`).
* **A convex deltahedron has `A_surf = A`**: every nucleon is a vertex of the hull, so it is
  three-dimensional and yet has **no interior at all**. Its surface fraction is constant, so the
  deficit renormalises the volume term and contributes no `A`-dependence whatever
  (`linearSurface_not_hasBulk`).

The satisfying case is exactly the one `CoordinationSurfaceDeficit` assumed:
`A_surf = c·A^θ` with `0 < θ < 1` (`rationalPowerSurface_hasBulk` and `powerSurface_hasBulk`),
which is where the compact-packing hypothesis `θ = 2/3` lives.

-- Ref: [leitner2026] folio/quantum-observable-universe/lean/QOU/MassTheory/SurfaceExponentIsDimension.lean
-- Ref: [leitner2026] folio/quantum-observable-universe/lean/QOU/MassTheory/CoordinationSurfaceDeficit.lean
-- Ref: [leitner2026] folio/quantum-observable-universe/lean/QOU/MassTheory/AffineCountIsNotASurfaceTerm.lean
-- Ref: [leitner2026] computations/probes/geometric_saturation_and_labelling_probe.py
-/

namespace QOU.Mass.CoordinationBulkCriterion

open QOU.Mass.SurfaceExponentIsDimension

/-! ## Part 1 — affine bond counts are all `p = 1` -/

/-- **Every affine bond count is the `p = 1` member of the family**, whatever `α` and `β` are. -/
theorem affine_eq_perNucleonExp (ε α β A : ℝ) (hA : 0 < A) :
    ε * affineBondCount α β A / A = perNucleonExp (ε * α) (-(ε * β)) 1 A := by
  unfold perNucleonExp
  rw [affine_perNucleon ε α β A (ne_of_gt hA), Real.rpow_neg_one]
  field_simp
  ring

end QOU.Mass.CoordinationBulkCriterion
