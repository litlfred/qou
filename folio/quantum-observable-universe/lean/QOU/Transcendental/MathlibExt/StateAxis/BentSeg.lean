import QOU.Transcendental.MathlibExt.StateAxis.BentLeft
import QOU.Transcendental.MathlibExt.StateAxis.BentRight
import QOU.Transcendental.MathlibExt.StateAxis.KernelLower
import QOU.Transcendental.MathlibExt.StateAxis.KernelUpper
import MathlibExt.ImaginarySquareRoot
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The segment of the bent path

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 bent_seg
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- On the segment the exponent is at most its value at the saddle. -/
theorem bent_seg {c : ℝ} (c0 : 0.257 < c) (c1 : c < 0.2745) (crit : upperDer 2 (-1) (-1 + c * I) = 0) {s₀ : ℝ}
    (h0 : 0 ≤ s₀) (h0' : s₀ ≤ 1 / 4) {K : ℝ}
    (hK : K = Real.exp 54 + 8 * Real.exp 49) {M : ℝ}
    (hM : M = upper 2 (-1) (-1 + c * I + s₀ * (-1 - I))) {t : ℝ} {b : ℂ} (ht : 0 < t)
    (t1 : 2 * Real.pi * t ≤ 1) (hr : 0 < b.re) (hb : b ^ 2 = t * I) {h₁ h₂ : ℝ} (e1 : h₁ = (t + c - 1 / 2) / (4 * b.re))
    (e2 : h₂ = (t + c) / (4 * b.re)) :
    ‖I * ∫ x in h₁..(h₂ - s₀ / (2 * b.re)), powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (x + h₂ * I)‖ ≤ K * Real.exp (M / t) * (8 * b.re)⁻¹ := by
  have pi := Real.pi_pos
  have K1 : Real.exp 54 ≤ K := by rw [hK]; linarith [Real.exp_pos 49]
  have K2 : 8 * Real.exp 49 ≤ K := by rw [hK]; linarith [Real.exp_pos 54]
  have K0 : 0 < K := (Real.exp_pos 54).trans_le K1
  have tt : t ≤ 1 / 6 := by nlinarith [Real.pi_gt_d2]
  obtain ⟨eb, et⟩ := axis_root ht hb
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  obtain ⟨β, hβ⟩ : ∃ β, β = b.re := ⟨_, rfl⟩
  have hr' := hr
  rw [← hβ] at e1 e2 eb et hr ⊢
  have f1 : 4 * β * h₁ = t + c - 1 / 2 := by rw [e1]; field_simp
  have f2 : 4 * β * h₂ = t + c := by rw [e2]; field_simp
  have f1' : 4 * (β : ℂ) * h₁ = t + c - 1 / 2 := by have := congrArg (fun x : ℝ => (x : ℂ)) f1; push_cast at this; exact this
  have f2' : 4 * (β : ℂ) * h₂ = t + c := by have := congrArg (fun x : ℝ => (x : ℂ)) f2; push_cast at this; exact this
  have up : ∀ w z : ℂ, 2 * b * w = 1 + b ^ 2 + z → 0 ≤ z.im → z.re ≤ 1 → ∀ F : ℝ, upper 2 (-1) z ≤ F →
      ‖powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) w‖ ≤ K * Real.exp (F / t) := fun w z hw h1 h2 F hF => by
    refine (kernel_upper (A := 2) (D := 1) rfl (-1) ht t1 hr' hb hw h1 h2).trans ?_
    gcongr
  obtain ⟨R, hR⟩ : ∃ R, R = Real.exp (M / t) := ⟨_, rfl⟩
  have R0 : 0 < R := hR ▸ Real.exp_pos _
  rw [← hR]
  have len : h₂ - h₁ = (8 * β)⁻¹ := by rw [e1, e2]; field_simp; ring
  have q0 : 0 ≤ s₀ / (2 * β) := by positivity
  have q1 : s₀ / (2 * β) ≤ (8 * β)⁻¹ := by
    rw [div_le_iff₀ (by positivity)]; field_simp; linarith
  rw [norm_mul, norm_I, one_mul]
  refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := K * R) fun x hx => ?_).trans
    (mul_le_mul_of_nonneg_left (by rw [abs_of_nonneg (by linarith)]; linarith) (by positivity))
  rw [uIoc_of_le (by linarith)] at hx
  obtain ⟨s, hs⟩ : ∃ s, s = 2 * β * (h₂ - x) := ⟨_, rfl⟩
  have s0 : s₀ ≤ s := by
    have h3 : s₀ / (2 * β) ≤ h₂ - x := by linarith [hx.2]
    rw [div_le_iff₀ (by positivity)] at h3
    rw [hs]; linarith
  have s1 : s ≤ 1 / 4 := by
    have : 2 * β * (h₂ - x) ≤ 2 * β * (h₂ - h₁) := by gcongr; exact hx.1.le
    rw [hs]; linarith
  have hw : 2 * b * (x + h₂ * I) = 1 + b ^ 2 + (-1 + c * I + s * (-1 - I)) := by
    rw [hb, eb, hs]; push_cast
    linear_combination (2 * β * (h₂ : ℂ)) * I_sq + I * f2'
  have B := (bent_left c0 c1 crit h0 h0' (h0.trans s0)).1 s0 s1
  rw [← hM] at B
  have im : (-1 + c * I + s * (-1 - I)).im = c - s := by simp; ring
  have re : (-1 + c * I + s * (-1 - I)).re = -1 - s := by simp; ring
  rw [hR]
  exact up _ _ hw (by rw [im]; linarith) (by rw [re]; linarith) _ B

end Complex.StateAxis
