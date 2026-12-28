import QOU.Transcendental.MathlibExt.StateAxis.KernelUpper
import QOU.Transcendental.MathlibExt.StateAxis.KernelLower
import QOU.Transcendental.MathlibExt.StateAxis.DiagBound
import QOU.Transcendental.MathlibExt.StateAxis.AxisRoot
import QOU.Transcendental.MathlibExt.StateHeight.PowKernelLineLe
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The line integral on the imaginary axis

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 axis_line_le
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.StateHeight Complex.Faddeev in
/-- **For `b² = it` the state integral over the line through a critical point** is at most a multiple of
`t^{−1/2} e^{M/t}`, where `M` is the value of the exponent at the critical point. -/
theorem axis_line_le {A D : ℕ} (hAD : A + D = 3) {m : ℝ} {z₀ : ℂ} (h1 : -1 < z₀.re) (h2 : z₀.re < 0)
    (crit : actionDer A D m z₀ = 0) (σ1 : -1 < z₀.re + z₀.im) (σ2 : z₀.re + z₀.im < 0) {κ : ℝ} (hκ : 0 < κ)
    (hup : ∀ E : ℂ, ‖E‖ ≤ Real.exp (-(Real.pi * (1 + (z₀.re + z₀.im)))) →
      A * Real.pi / 2 * (z₀.re + z₀.im) - Real.pi * m + 3 / 2 * ((1 + I) * log (1 + E)).re ≤ -κ)
    (hlo : ∀ E : ℂ, ‖E‖ ≤ Real.exp (Real.pi * (z₀.re + z₀.im)) →
      κ ≤ -(D * Real.pi / 2 * (z₀.re + z₀.im)) - Real.pi * m + 3 / 2 * ((1 + I) * log (1 + E)).re) :
    ∃ C : ℝ, ∀ (t : ℝ) (b : ℂ), 0 < t → 2 * Real.pi * t ≤ 1 → 2 * t ≤ Real.pi * (1 + (z₀.re + z₀.im)) → 0 < b.re →
      b ^ 2 = t * I → ‖powLine A D ((1 + (z₀.re + z₀.im) + t) / (4 * b.re)) b (m / b)‖ ≤
        C * (b.re⁻¹ * Real.exp (((-I * action A D m z₀).re + (A * Real.pi / 4 + Real.pi * m - Real.pi / 8)) / t)) := by
  have pi := Real.pi_pos
  obtain ⟨M, hM⟩ : ∃ M, M = (-I * action A D m z₀).re + (A * Real.pi / 4 + Real.pi * m - Real.pi / 8) := ⟨_, rfl⟩
  obtain ⟨K, hK⟩ : ∃ K, K = Real.exp 54 + 8 * Real.exp 49 := ⟨_, rfl⟩
  have K1 : Real.exp 54 ≤ K := by rw [hK]; linarith [Real.exp_pos 49]
  have K2 : 8 * Real.exp 49 ≤ K := by rw [hK]; linarith [Real.exp_pos 54]
  have K0 : 0 < K := (Real.exp_pos 54).trans_le K1
  refine ⟨K * Real.exp κ * κ⁻¹, fun t b ht t1 t2 hr hb => ?_⟩
  obtain ⟨eb, et⟩ := axis_root ht hb
  obtain ⟨β, hβ⟩ : ∃ β, β = b.re := ⟨_, rfl⟩
  rw [← hβ] at eb et hr ⊢
  rw [← hM]
  have tt : t ≤ 1 := by nlinarith [Real.two_le_pi]
  obtain ⟨y₁, hy⟩ : ∃ y₁, y₁ = (z₀.re + 1 - (1 + (z₀.re + z₀.im) + t) / 2) / (2 * β) := ⟨_, rfl⟩
  have hy' : 2 * β * y₁ = z₀.re + 1 - (1 + (z₀.re + z₀.im) + t) / 2 := by rw [hy]; field_simp
  -- the pointwise bound
  have pt : ∀ y : ℝ, ‖powKernel A D b (m / b) (((1 + (z₀.re + z₀.im) + t) / (4 * β) : ℝ) + ((y - y₁ : ℝ) : ℂ) * I)‖ ≤
      K * Real.exp κ * Real.exp (M / t) * Real.exp (-(2 * κ * β * |y|)) := by
    intro y
    obtain ⟨z, hz⟩ : ∃ z, z = z₀ + ((2 * β * y : ℝ) : ℂ) * (-1 + I) := ⟨_, rfl⟩
    have hyc : (2 * β * y₁ : ℂ) = z₀.re + 1 - (1 + (z₀.re + z₀.im) + t) / 2 := by
      exact_mod_cast congrArg (fun x : ℝ => (x : ℂ)) hy'
    have β0 : (β : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
    have hw : 2 * b * (((1 + (z₀.re + z₀.im) + t) / (4 * β) : ℝ) + ((y - y₁ : ℝ) : ℂ) * I) = 1 + b ^ 2 + z := by
      have a : 2 * (β * (1 + I)) * (((1 + (z₀.re + z₀.im) + t) / (4 * β) : ℝ) : ℂ) =
          (1 + (z₀.re + z₀.im) + t) / 2 * (1 + I) := by push_cast; field_simp; ring
      rw [hb, eb, mul_add, a, hz]
      conv_rhs => rw [← re_add_im z₀]
      push_cast
      linear_combination (2 * β * (y : ℂ) - 2 * β * y₁) * I_sq + (1 - I) * hyc
    have re : z.re = z₀.re - 2 * β * y := by rw [hz]; simp; ring
    have im : z.im = z₀.im + 2 * β * y := by rw [hz]; simp
    have d := diag_bound hAD h1 h2 crit σ1 σ2 hκ.le hup hlo (2 * β * y)
    rw [← hz, ← hM] at d
    have fin : ∀ F : ℝ, F ≤ M - κ * max (|2 * β * y| - 1) 0 →
        Real.exp (F / t) ≤ Real.exp κ * Real.exp (M / t) * Real.exp (-(2 * κ * β * |y|)) := by
      intro F hF
      rw [← Real.exp_add, ← Real.exp_add]
      refine Real.exp_le_exp.2 ?_
      have a : |2 * β * y| = 2 * β * |y| := by rw [abs_mul, abs_of_pos (by positivity)]
      rw [a] at hF
      have x0 : 0 ≤ max (2 * β * |y| - 1) 0 := le_max_right _ _
      have x1 : 2 * β * |y| - 1 ≤ max (2 * β * |y| - 1) 0 := le_max_left _ _
      have x2 : κ * max (2 * β * |y| - 1) 0 ≤ κ * max (2 * β * |y| - 1) 0 / t := by
        rw [le_div_iff₀ ht]; nlinarith [mul_nonneg hκ.le x0]
      have x3 : F / t ≤ M / t - κ * max (2 * β * |y| - 1) 0 / t := by rw [← sub_div]; gcongr
      nlinarith [mul_le_mul_of_nonneg_left x1 hκ.le]
    have c : ∀ F : ℝ, 0 ≤ K → Real.exp (F / t) ≤ Real.exp κ * Real.exp (M / t) * Real.exp (-(2 * κ * β * |y|)) →
        K * Real.exp (F / t) ≤ K * Real.exp κ * Real.exp (M / t) * Real.exp (-(2 * κ * β * |y|)) := fun F _ h => by
      refine (mul_le_mul_of_nonneg_left h K0.le).trans (le_of_eq (by ring))
    rcases le_total 0 z.im with i | i
    · refine ((kernel_upper hAD m ht t1 (hβ ▸ hr) hb hw i (by linarith)).trans ?_).trans (c _ K0.le (fin _ (d.1 i)))
      gcongr
    · refine ((kernel_lower hAD m ht t1 (hβ ▸ hr) hb hw i ?_).trans ?_).trans (c _ K0.le (fin _ (d.2 i)))
      · refine t2.trans (mul_le_mul_of_nonneg_left ?_ pi.le)
        linarith
      · gcongr
  have ig : Integrable fun y : ℝ => K * Real.exp κ * Real.exp (M / t) * Real.exp (-(2 * κ * β * |y|)) :=
    (RamanujanMaster.integrable_exp_neg_mul_abs (by positivity)).const_mul _
  rw [powLine, ← integral_sub_right_eq_self _ y₁]
  refine (norm_integral_le_of_norm_le ig (Eventually.of_forall pt)).trans (le_of_eq ?_)
  rw [integral_const_mul, integral_comp_abs (f := fun x : ℝ => Real.exp (-(2 * κ * β * x)))]
  have := integral_exp_mul_Ioi (a := -(2 * κ * β)) (by have : 0 < 2 * κ * β := by positivity
                                                       linarith) 0
  simp only [neg_mul, mul_zero, Real.exp_zero] at this
  rw [this]
  field_simp

end Complex.StateAxis
