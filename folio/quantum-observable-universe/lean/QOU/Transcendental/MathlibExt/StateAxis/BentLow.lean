import QOU.Transcendental.MathlibExt.StateAxis.AxisDiffShift
import QOU.Transcendental.MathlibExt.StateAxis.BentLeft
import QOU.Transcendental.MathlibExt.StateAxis.BentRight
import QOU.Transcendental.MathlibExt.StateAxis.KernelLower
import QOU.Transcendental.MathlibExt.StateAxis.KernelUpper
import MathlibExt.ImaginarySquareRoot
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The lower half line of the bent path

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 bent_low
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- On the lower half line the exponent falls from the saddle, linearly at the end. Here the half line begins at the distance `s₀` from the saddle. -/
theorem bent_low {c : ℝ} (c0 : 0.257 < c) (c1 : c < 0.2745) (crit : upperDer 2 (-1) (-1 + c * I) = 0) {s₀ : ℝ}
    (h0 : 0 ≤ s₀) (h0' : s₀ ≤ c / 2) {K : ℝ}
    (hK : K = Real.exp 54 + 8 * Real.exp 49) {M : ℝ}
    (hM : M = upper 2 (-1) (-1 + c * I + s₀ * (1 - I))) {t : ℝ} {b : ℂ} (ht : 0 < t)
    (t1 : 2 * Real.pi * t ≤ 1) (hr : 0 < b.re) (hb : b ^ 2 = t * I) {h₁ h₂ : ℝ} (e1 : h₁ = (t + c - 1 / 2) / (4 * b.re))
    (e2 : h₂ = (t + c) / (4 * b.re)) :
    IntegrableOn (fun y : ℝ => powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I)) (Iic (h₂ - s₀ / (2 * b.re))) ∧
      ‖∫ y in Iic (h₂ - s₀ / (2 * b.re)), powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I)‖ ≤
        K * Real.exp 1 * Real.exp (M / t) * (2 * b.re)⁻¹ := by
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
  have low : ∀ w z : ℂ, 2 * b * w = 1 + b ^ 2 + z → z.im ≤ 0 → 2 * t ≤ Real.pi * (1 + z.re) → ∀ F : ℝ, lower 1 (-1) z ≤ F →
      ‖powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) w‖ ≤ K * Real.exp (F / t) := fun w z hw h1 h2 F hF => by
    refine (kernel_lower (A := 2) (D := 1) rfl (-1) ht t1 hr' hb hw h1 h2).trans ?_
    gcongr
  obtain ⟨R, hR⟩ : ∃ R, R = Real.exp (M / t) := ⟨_, rfl⟩
  have R0 : 0 < R := hR ▸ Real.exp_pos _
  rw [← hR]
  have ig : IntegrableOn (fun y : ℝ => K * Real.exp 1 * R * Real.exp (-(2 * β * h₂)) * Real.exp (2 * β * y)) (Iic (h₂ - s₀ / (2 * β))) :=
    (integrableOn_exp_mul_Iic (by positivity) _).const_mul _
  have bd : ∀ y ∈ Iic (h₂ - s₀ / (2 * β)), ‖powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I)‖ ≤
      K * Real.exp 1 * R * Real.exp (-(2 * β * h₂)) * Real.exp (2 * β * y) := fun y hy => by
    obtain ⟨s, hs⟩ : ∃ s, s = 2 * β * (h₂ - y) := ⟨_, rfl⟩
    have s0 : s₀ ≤ s := by
      have h3 : s₀ / (2 * β) ≤ h₂ - y := by have := mem_Iic.1 hy; linarith
      rw [div_le_iff₀ (by positivity)] at h3
      rw [hs]; linarith
    have hw : 2 * b * (h₂ + y * I) = 1 + b ^ 2 + (-1 + c * I + s * (1 - I)) := by
      rw [hb, eb, hs]; push_cast
      linear_combination (2 * β * (y : ℂ)) * I_sq + I * f2'
    have B := bent_right (by linarith) c1 crit h0 h0' s0
    rw [← hM] at B
    have im : (-1 + c * I + s * (1 - I)).im = c - s := by simp; ring
    have re : (-1 + c * I + s * (1 - I)).re = -1 + s := by simp
    have k : ‖powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I)‖ ≤ K * Real.exp ((M - max (s - 1) 0) / t) := by
      rcases le_total s c with h | h
      · exact up _ _ hw (by rw [im]; linarith) (by rw [re]; linarith) _ (B.1 (by rw [im]; linarith))
      · refine low _ _ hw (by rw [im]; linarith) ?_ _ (B.2 (by rw [im]; linarith))
        rw [re]; nlinarith [Real.pi_gt_d2]
    refine k.trans ?_
    rw [hR, mul_assoc K, mul_assoc K, mul_assoc K, ← Real.exp_add, ← Real.exp_add, ← Real.exp_add]
    refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) K0.le
    have x0 : 0 ≤ max (s - 1) 0 := le_max_right _ _
    have x1 : s - 1 ≤ max (s - 1) 0 := le_max_left _ _
    have x2 : max (s - 1) 0 ≤ max (s - 1) 0 / t := by rw [le_div_iff₀ ht]; nlinarith
    rw [sub_div]
    linarith
  have h20 : 0 < h₂ := by rw [e2]; positivity
  have co : Continuous fun y : ℝ => powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I) := by
    refine continuous_iff_continuousAt.2 fun y => ?_
    have := (axis_diff_shift 2 1 (((-1 : ℝ) : ℂ) / b) ht hb hr' (w := h₂ + y * I) (Or.inl (by simpa using h20))).continuousAt
    exact this.comp (f := fun y : ℝ => (h₂ + y * I : ℂ)) (by fun_prop)
  have bd' := (ae_restrict_iff' (μ := volume) measurableSet_Iic).2 (Eventually.of_forall bd)
  refine ⟨ig.mono' co.aestronglyMeasurable bd', (norm_integral_le_of_norm_le ig bd').trans ?_⟩
  · have le : Real.exp (2 * β * (h₂ - s₀ / (2 * β))) ≤ Real.exp (2 * β * h₂) := by
      have : 0 ≤ s₀ / (2 * β) := by positivity
      gcongr; linarith
    rw [integral_const_mul, integral_exp_mul_Iic (by positivity)]
    refine (mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right le (by positivity)) (by positivity)).trans (le_of_eq ?_)
    rw [mul_div_assoc', mul_assoc _ (Real.exp (-(2 * β * h₂))),
      ← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one, div_eq_mul_inv]

end Complex.StateAxis
