/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExistsLineBelow
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralAddInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.StripValueEq

/-!
# Faddeev's integral: shift equations of the extension

Archimedean step: T3 `halfPlaneValue_add_inv_of_lt`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- The shift equation by `1/b` for `0 < Re w < Re b`. -/
theorem halfPlaneValue_add_inv_of_lt (hb : 0 < b.re) (h0 : 0 < w.re) (h1 : w.re < b.re) :
    halfPlaneValue b (w + b⁻¹) = (1 - expMul b⁻¹ w) * halfPlaneValue b w := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hr : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  obtain ⟨c, hg, hg'⟩ := exists_lineBelow hb
  have e : ∀ v : ℂ, 0 < v.re → v.re < b.re + b⁻¹.re → halfPlaneValue b v = expNegIntegral c b v := by
    intro v hv hv'
    rw [halfPlaneValue_eq hb hv (n := 0) (by constructor <;> simp only [Nat.cast_zero, zero_mul, sub_zero] <;> linarith)]
    simp only [shiftRight, Finset.range_zero, Finset.prod_empty, mul_one, Nat.cast_zero, zero_mul, sub_zero]
    exact stripValue_eq hg hg' hv hv'
  rw [e _ (by rw [add_re]; linarith) (by rw [add_re]; linarith), e _ h0 (by linarith)]
  exact expNegIntegral_add_inv hg hg' h0 h1

end Complex.Faddeev
