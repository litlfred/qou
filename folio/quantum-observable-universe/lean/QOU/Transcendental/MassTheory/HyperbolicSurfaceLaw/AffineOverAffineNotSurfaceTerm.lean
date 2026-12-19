import QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw.HasDerivAtHypVol
import QOU.Transcendental.MassTheory.CoordinationBulkCriterion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-!
# `HyperbolicSurfaceLaw`, step 14 of 14: `affine_over_affine_not_surfaceTerm`

Split from `QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 affine_over_affine_not_surfaceTerm
-/

set_option autoImplicit false


namespace QOU.Mass.HyperbolicSurfaceLaw

open Real Filter QOU.Mass.CoordinationBulkCriterion

/-- **An affine singular count over an affine cell count is not a surface term.** Their ratio tends
to the nonzero constant `α_s/α_c` — a constant renormalisation of the bulk, exactly as the
hyperbolic ball gives. Every Seifert invariant of the canonical closure measured so far is affine
in `A`; whether the singular count is too is the open computation. -/
theorem affine_over_affine_not_surfaceTerm (αc βc αs βs : ℝ) (hαc : 0 < αc) (hαs : αs ≠ 0) :
    ¬ StokesSurfaceTerm (fun A => αc * A + βc) (fun A => αs * A + βs) := by
  rintro ⟨-, h⟩
  have heq : (fun A : ℝ => (αs * A + βs) / (αc * A + βc)) =ᶠ[atTop]
      (fun A => (αs + βs / A) / (αc + βc / A)) := by
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with A hA
    field_simp
  have hnum : Tendsto (fun A : ℝ => αs + βs / A) atTop (nhds (αs + 0)) :=
    tendsto_const_nhds.add (by simpa [div_eq_mul_inv] using tendsto_inv_atTop_zero.const_mul βs)
  have hden : Tendsto (fun A : ℝ => αc + βc / A) atTop (nhds (αc + 0)) :=
    tendsto_const_nhds.add (by simpa [div_eq_mul_inv] using tendsto_inv_atTop_zero.const_mul βc)
  have hlim : Tendsto (fun A : ℝ => (αs + βs / A) / (αc + βc / A)) atTop (nhds ((αs + 0) / (αc + 0))) :=
    hnum.div hden (by simpa using hαc.ne')
  have h' := Filter.Tendsto.congr' heq h
  have := tendsto_nhds_unique h' hlim
  simp at this
  exact hαs (div_eq_zero_iff.mp this.symm |>.resolve_right hαc.ne')

/-! ## Finite-volume neutrality offset and sign-change obstruction (`bean qou-17mq`)

On a finite-volume quotient, a kernel shifted by its volume-weighted average
`μ = (w₁ * K₁ + w₂ * K₂) / (w₁ + w₂)` has weighted sum identically zero, and whenever
`K₁ < K₂` with positive volume weights `0 < w₁`, `0 < w₂`, the subtracted kernel
takes both signs (`K₁ - μ < 0 < K₂ - μ`), whereas an unsubtracted strictly positive
kernel has strictly positive weighted sum (`0 < w₁ * K₁ + w₂ * K₂`). -/


end QOU.Mass.HyperbolicSurfaceLaw
