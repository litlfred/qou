import QOU.Transcendental.MathlibExt.StateAxis.BentLeft
import QOU.Transcendental.MathlibExt.StateAxis.BentRight
import QOU.Transcendental.MathlibExt.StateAxis.KernelLower
import QOU.Transcendental.MathlibExt.StateAxis.KernelUpper
import MathlibExt.ImaginarySquareRoot
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The upper half line of the bent path

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 bent_high
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- On the upper half line the exponent falls linearly. -/
theorem bent_high {c : ℝ} (c0 : 0.257 < c) (c1 : c < 0.2745) (crit : upperDer 2 (-1) (-1 + c * I) = 0) {s₀ : ℝ}
    (h0 : 0 ≤ s₀) (h0' : s₀ ≤ 1 / 4) {K : ℝ}
    (hK : K = Real.exp 54 + 8 * Real.exp 49) {M : ℝ}
    (hM : M = upper 2 (-1) (-1 + c * I + s₀ * (-1 - I))) {t : ℝ} {b : ℂ} (ht : 0 < t)
    (t1 : 2 * Real.pi * t ≤ 1) (hr : 0 < b.re) (hb : b ^ 2 = t * I) {h₁ h₂ : ℝ} (e1 : h₁ = (t + c - 1 / 2) / (4 * b.re))
    (e2 : h₂ = (t + c) / (4 * b.re)) :
    ‖∫ y in Ioi h₂, powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₁ + y * I)‖ ≤ K * Real.exp 1 * Real.exp (M / t) * (10 * b.re⁻¹) := by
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
  have ig : IntegrableOn (fun y : ℝ => K * Real.exp 1 * R * Real.exp (β / 10 * h₂) * Real.exp (-(β / 10) * y)) (Ioi h₂) :=
    (integrableOn_exp_mul_Ioi (by linarith) h₂).const_mul _
  refine (norm_integral_le_of_norm_le ig ((ae_restrict_iff' measurableSet_Ioi).2
    (Eventually.of_forall fun y hy => ?_))).trans (le_of_eq ?_)
  · obtain ⟨s, hs⟩ : ∃ s, s = 2 * β * (y - h₂) := ⟨_, rfl⟩
    have s0 : 0 ≤ s := by rw [hs]; have := mem_Ioi.1 hy; have : 0 ≤ y - h₂ := by linarith
                          positivity
    have hw : 2 * b * (h₁ + y * I) = 1 + b ^ 2 + (-1 + c * I + ((1 / 4 : ℝ) : ℂ) * (-1 - I) + s * (-1 + I)) := by
      rw [hb, eb, hs]; push_cast
      linear_combination (2 * β * (y : ℂ)) * I_sq + (1 + I) / 2 * f1' - (1 - I) / 2 * f2'
    have B := (bent_left c0 c1 crit h0 h0' s0).2
    rw [← hM] at B
    have im : (-1 + c * I + ((1 / 4 : ℝ) : ℂ) * (-1 - I) + s * (-1 + I)).im = c - 1 / 4 + s := by simp; ring
    have re : (-1 + c * I + ((1 / 4 : ℝ) : ℂ) * (-1 - I) + s * (-1 + I)).re = -(5 / 4) - s := by simp; ring
    refine (up _ _ hw (by rw [im]; linarith) (by rw [re]; linarith) _ B).trans ?_
    rw [hR, mul_assoc K, mul_assoc K, mul_assoc K, ← Real.exp_add, ← Real.exp_add, ← Real.exp_add]
    refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) K0.le
    have x2 : 1 / 20 * s ≤ 1 / 20 * s / t := by rw [le_div_iff₀ ht]; nlinarith
    rw [sub_div]
    linarith
  · rw [integral_const_mul, integral_exp_mul_Ioi (by linarith) h₂, neg_div_neg_eq, mul_div_assoc',
      mul_assoc _ (Real.exp (β / 10 * h₂)), ← Real.exp_add, show β / 10 * h₂ + -(β / 10) * h₂ = 0 by ring, Real.exp_zero, mul_one]
    field_simp

end Complex.StateAxis
