/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# Closed curves, and the integral of a derivative along one

Archimedean step: T3 `IsClosedCurve.integral_deriv`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.ResidueTheorem

open Set MeasureTheory intervalIntegral

/-- `γ` is a closed curve on `[a, b]` with velocity `γ'`: it is continuous, has the derivative `γ'`
outside a countable set (the corners), and `γ'` is integrable. Every closed piecewise `C¹` curve is
one. -/
structure IsClosedCurve (γ γ' : ℝ → ℂ) (a b : ℝ) (s : Set ℝ) : Prop where
  le : a ≤ b
  cont : ContinuousOn γ (Icc a b)
  corners : s.Countable
  deriv : ∀ t ∈ Ioo a b \ s, HasDerivAt γ (γ' t) t
  int : IntervalIntegrable γ' MeasureTheory.volume a b
  closed : γ a = γ b

/-- `∮ f(z) dz` along `γ`. -/
noncomputable def curveIntegral (γ γ' : ℝ → ℂ) (a b : ℝ) (f : ℂ → ℂ) : ℂ :=
  ∫ t in a..b, f (γ t) * γ' t

/-- The winding number `(2πi)⁻¹ ∮ dz / (z - p)` of `γ` around `p`. -/
noncomputable def winding (γ γ' : ℝ → ℂ) (a b : ℝ) (p : ℂ) : ℂ :=
  (2 * Real.pi * Complex.I)⁻¹ * curveIntegral γ γ' a b fun z => (z - p)⁻¹

/-- A derivative integrates to zero along a closed curve. -/
theorem IsClosedCurve.integral_deriv {γ γ' : ℝ → ℂ} {a b : ℝ} {s : Set ℝ}
    (h : IsClosedCurve γ γ' a b s) {F f : ℂ → ℂ}
    (hF : ∀ t ∈ Icc a b, HasDerivAt F (f (γ t)) (γ t))
    (hf : ContinuousOn (fun t => f (γ t)) (Icc a b)) : curveIntegral γ γ' a b f = 0 := by
  have hi : IntervalIntegrable (fun t => f (γ t) * γ' t) MeasureTheory.volume a b :=
    h.int.continuousOn_mul (by rwa [uIcc_of_le h.le])
  rw [curveIntegral, integral_eq_of_hasDerivAt_off_countable_of_le (F ∘ γ) _ h.le h.corners
    (fun t ht => (hF t ht).continuousAt.comp_continuousWithinAt (h.cont t ht))
    (fun t ht => (hF t (Ioo_subset_Icc_self ht.1)).comp t (h.deriv t ht)) hi]
  simp [h.closed]

end QOU.MathlibExt.ResidueTheorem
