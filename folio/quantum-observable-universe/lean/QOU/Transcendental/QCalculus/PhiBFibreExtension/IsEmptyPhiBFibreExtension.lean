/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral
import QOU.Transcendental.QCalculus.PhiBFibreExtension.OffAxisBridge

/-!
# Faddeev's quantum dilogarithm for real `b`

Archimedean step: T3 `isEmpty_phiBFibreExtension`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open QOU.MathlibExt.FaddeevPhiBRealIntegral (kernel J phase phiB integrableOn_kernel_Ioi_zero)

namespace Complex.Faddeev

/-- **When `b²` is a ratio of two odd positive integers no such extension exists as a total function**: the unguarded
`b`-shift forces the value `0` at the origin, while `phiB b 0 ≠ 0`. -/
theorem isEmpty_phiBFibreExtension {b : ℝ} {m n : ℕ} (h : (2 * m + 1) * b ^ 2 = 2 * n + 1) :
    IsEmpty (QOU.MathlibExt.PhiBFibreExtension b) := by
  refine ⟨fun e => ?_⟩
  have hF := e.faddeev
  have hb : 0 < b := by simpa using hF.hb
  have hb0 : (b:ℂ) ≠ 0 := ofReal_ne_zero.2 hb.ne'
  have hc : ((2 * m + 1 : ℂ)) * b ^ 2 = 2 * n + 1 := by exact_mod_cast congrArg (fun r : ℝ => (r:ℂ)) h
  set z : ℂ := I * (2 * n + 1) / (2 * b) with hz
  have key : ∀ j : ℕ, e.Φ (z - I * (b / 2) - j * (I * b)) = 0 := fun j => by
    induction j with
    | zero =>
      have h1 : 2 * Real.pi * b * z = Real.pi * I + n * (2 * Real.pi * I) := by rw [hz]; field_simp; ring
      have h2 := hF.shift_b z
      rw [h1, exp_add, exp_pi_mul_I, exp_nat_mul_two_pi_mul_I, neg_one_mul, add_neg_cancel, zero_mul] at h2
      simpa using h2
    | succ j ih =>
      have h2 := hF.shift_b (z - I * (b / 2) - j * (I * b) - I * (b / 2))
      rw [show z - I * (b / 2) - j * (I * b) - I * (b / 2) + I * (b / 2) = z - I * (b / 2) - j * (I * b) by ring, ih, mul_zero] at h2
      rw [← h2]; congr 1; push_cast; ring
  have hx : e.Φ ((0:ℝ):ℂ) = 0 := by
    rw [← key m]; congr 1; rw [hz, ofReal_zero]; field_simp; linear_combination I * hc
  rw [e.extends_phiB] at hx
  exact exp_ne_zero _ hx

end Complex.Faddeev
