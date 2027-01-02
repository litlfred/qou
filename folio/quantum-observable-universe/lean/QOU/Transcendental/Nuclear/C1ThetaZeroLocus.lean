import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.Meromorphic.Order
import QOU.Transcendental.Nuclear.C1ConnectionPoles
import QOU.Transcendental.Nuclear.C1ConnectionPoles.ArgumentPrincipleAnnulusFinset

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The converse q-theta zero locus

`QOU/QBeta/C1ConnectionPoles.lean` proves that `θ_P` vanishes on `−P^{2ℤ}` and
that the winding difference across one fundamental annulus is exactly `2πi`
(`qTheta_winding_step`). Read through the argument principle, that says the
annulus `ρ < ‖z‖ < P²ρ` contains **exactly one** zero, counted with
multiplicity — which is the converse of the vanishing theorem, and what upgrades
the C1 pole divisor from `⊇` to `=`.

This file takes that last step. Everything general it needs is already proved:

| | |
|---|---|
| the annulus argument principle, factors off the contours | `argumentPrinciple_annulus_filter` |
| analytic functions factorise over their zeros | `CircleIntegralFinsetSum.exists_finset_factorisation` |
| the contour identity for `θ_P` | `qTheta_winding_step` |
| `θ_P(−P^{2k}) = 0` | `qTheta_neg_zpow_eq_zero` |

What is θ-specific, and is done here:

* `isPreconnected_openAnnulus` — the factorisation needs a *connected* open set,
  and an open annulus is `exp` of a convex strip.
* `qThetaC_ne_zero_outer` — non-vanishing on `‖z‖ = ρ` propagates to
  `‖z‖ = P²ρ` through the functional equation, so both contours are clean from
  the single hypothesis `qTheta_winding_step` already asks for.
* `qThetaC_zero_count_annulus` — the count is `1`.
* `qThetaC_zero_locus_annulus` — hence a single simple zero, and if a lattice
  point `−P^{2k}` lies in the annulus it *is* that zero.

-- Ref: [leitner2026] bean `qou-argp` — the converse theta zero locus.

Archimedean step: T3 `isPreconnected_openAnnulus`. The remaining 13 statement(s) of this file are one per module in the `C1ThetaZeroLocus/` chain; import `QOU.Transcendental.Nuclear.C1ThetaZeroLocus.QThetaCAnalyticOrderAtNegZpow` for all of them.
-/

open scoped Real
open Metric Filter Topology

namespace QOU.QBeta.C1Poles

section OpenAnnulus

/-- **An open annulus in `ℂ` is preconnected.**

It is the image under `Complex.exp` of the strip `log r < re z < log R`, which is
a preimage of an interval under an `ℝ`-linear map, hence convex.

Needed because `exists_finset_factorisation` runs the identity theorem, which
wants a connected domain: an annulus is the smallest such domain containing the
two contour circles of `qTheta_winding_step`. -/
theorem isPreconnected_openAnnulus {r R : ℝ} (hr : 0 < r) (hrR : r < R) :
    IsPreconnected {z : ℂ | r < ‖z‖ ∧ ‖z‖ < R} := by
  have hR : (0:ℝ) < R := lt_trans hr hrR
  have hlin : IsLinearMap ℝ Complex.re := ⟨Complex.add_re, fun c z => Complex.smul_re c z⟩
  have hstrip : Convex ℝ (Complex.re ⁻¹' Set.Ioo (Real.log r) (Real.log R)) :=
    (convex_Ioo _ _).is_linear_preimage hlin
  have himg : {z : ℂ | r < ‖z‖ ∧ ‖z‖ < R}
      = Complex.exp '' (Complex.re ⁻¹' Set.Ioo (Real.log r) (Real.log R)) := by
    ext w
    constructor
    · rintro ⟨h1, h2⟩
      have hw0 : w ≠ 0 := by
        intro h
        rw [h, norm_zero] at h1
        linarith
      refine ⟨Complex.log w, ?_, Complex.exp_log hw0⟩
      simp only [Set.mem_preimage, Set.mem_Ioo, Complex.log_re]
      exact ⟨Real.log_lt_log hr h1, Real.log_lt_log (lt_trans hr h1) h2⟩
    · rintro ⟨z, hz, rfl⟩
      simp only [Set.mem_preimage, Set.mem_Ioo] at hz
      rw [Set.mem_setOf_eq, Complex.norm_exp]
      refine ⟨?_, ?_⟩
      · calc r = Real.exp (Real.log r) := (Real.exp_log hr).symm
          _ < Real.exp z.re := Real.exp_lt_exp.2 hz.1
      · calc Real.exp z.re < Real.exp (Real.log R) := Real.exp_lt_exp.2 hz.2
          _ = R := Real.exp_log hR
  rw [himg]
  exact hstrip.isPreconnected.image _ Complex.continuous_exp.continuousOn

end OpenAnnulus

section OuterCircle

end OuterCircle

section Factorisation

end Factorisation

section CleanRadius

end CleanRadius

section ZeroCount

end ZeroCount

section FundamentalAnnulus

end FundamentalAnnulus

section Global

end Global

end QOU.QBeta.C1Poles
