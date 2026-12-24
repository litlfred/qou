import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import Mathlib.MeasureTheory.Integral.CircleIntegral
import QOU.Transcendental.MathlibExt.ArgumentPrincipleAnnulus
import QOU.Transcendental.MathlibExt.ArgumentPrincipleAnnulus.ArgumentPrincipleAnnulus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.Calculus.LogDeriv
import Mathlib.Analysis.Calculus.Deriv.CompMul
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# `EllipticAnnulusWinding`, step 2 of 3: `circleIntegral_logDeriv_dilation`

Split from `QOU.Transcendental.MathlibExt.EllipticAnnulusWinding` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 circleIntegral_logDeriv_dilation
-/


open Complex Real

namespace EllipticAnnulusWinding


/-- **The winding identity.** For `g` invariant under `w ↦ p w` on `ℂ*`,
`∮_{|z| = ‖p‖ ρ} g'/g = ∮_{|z| = ρ} g'/g` for `ρ > 0`. -/
theorem circleIntegral_logDeriv_dilation {g : ℂ → ℂ} {p : ℂ} (hp : p ≠ 0)
    (hinv : ∀ w, w ≠ 0 → g (p * w) = g w) {ρ : ℝ} (hρ : 0 < ρ) :
    (∮ z in C(0, ‖p‖ * ρ), logDeriv g z) = ∮ z in C(0, ρ), logDeriv g z := by
  rw [circleIntegral_scale_complex _ hp]
  refine circleIntegral.integral_congr hρ.le fun z hz => ?_
  have hz0 : z ≠ 0 := by
    intro h; rw [h] at hz; simp at hz; linarith
  exact logDeriv_dilation hinv hz0


end EllipticAnnulusWinding
