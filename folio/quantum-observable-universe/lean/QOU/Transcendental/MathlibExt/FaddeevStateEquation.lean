import QOU.Transcendental.MathlibExt.FaddeevStateEquation.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateEquation.StateKernelAdd
import QOU.Transcendental.MathlibExt.FaddeevStateEquation.StateNumerDerivStep

/-!
# The difference equations of the state integral

-- Ref: [garoufalidis-wheeler-modular] eq. (28) and §5.5.

`stateStrip h b ζ` is the integral over a line `Re w = h < 0` plus the contribution of the pole at
`0`. It agrees with the integral over a line to the right of `0`, but converges on the wider strip
`|Re ζ| < Re Q / 2 − h`. For `β = b` and for `β = b⁻¹` it satisfies

`F(ζ + β) + F(ζ − β) = (2 − e^{−2πi ζ β}) F(ζ)`.

*Why.* By the shift equation of `extension`,
`K(ζ, w + β) = −e^{2πi ζ β} (K(ζ + β, w) + K(ζ − β, w) − 2 K(ζ, w))` for the kernel `K`. Integrate over
the line and move the line on the left back; the poles match, because `e^{2πi β w} + e^{−2πi β w} − 2`
has a double zero at `w = 0`.

Archimedean step: T3 stateStrip_step
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- **The difference equation of the state integral**, for the steps `b` and `b⁻¹`. -/
theorem stateStrip_step {b β ζ : ℂ} (hb : 0 < b.re) (hβ : β = b ∨ β = b⁻¹) {h : ℝ} (h0 : h < 0)
    (a1 : -b.re < h) (a2 : -b⁻¹.re < h) (b1 : h + β.re < b.re) (b2 : h + β.re < b⁻¹.re)
    (hζ : |ζ.re| + β.re < (b + b⁻¹).re / 2 - h) :
    stateStrip h b (ζ + β) + stateStrip h b (ζ - β) =
      (2 - exp (-(2 * Real.pi * I * ζ * β))) * stateStrip h b ζ := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have hβ0 : β ≠ 0 := by rcases hβ with rfl | rfl; exacts [hb0, inv_ne_zero hb0]
  have hβr : 0 < β.re ∧ -β.re < h ∧ -β⁻¹.re < h := by
    rcases hβ with rfl | rfl
    · exact ⟨hb, a1, a2⟩
    · rw [inv_inv]; exact ⟨hbi, a2, a1⟩
  obtain ⟨p1, p2, p3⟩ := hβr
  have g0 := goodLine_left hb h0 a1 a2
  have int : ∀ ξ : ℂ, |ξ.re| < (b + b⁻¹).re / 2 - h →
      Integrable fun y : ℝ => stateKernel b ξ (h + y * I) := by
    intro ξ hξ
    obtain ⟨η, hη, C, hC⟩ := stateKernel_bound hb0 g0 hξ
    refine ((RamanujanMaster.integrable_exp_neg_mul_abs hη).const_mul C).mono'
      (Continuous.aestronglyMeasurable (continuous_iff_continuousAt.2 fun y => ?_))
      (Eventually.of_forall hC.self_of_nhds)
    exact ContinuousAt.comp (g := fun q : ℂ × ℂ × ℂ => stateKernel q.2.1 q.1 q.2.2)
      (f := fun y : ℝ => (ξ, b, (h + y * I : ℂ)))
      (stateKernel_analyticAt hb (g0.2.self_of_nhds y)).continuousAt (by fun_prop)
  have hz := abs_nonneg ζ.re
  have i1 := int (ζ + β) (by
    rw [add_re]; refine (abs_add_le _ _).trans_lt ?_; rw [abs_of_pos p1]; exact hζ)
  have i2 := int (ζ - β) (by
    rw [sub_re]; refine (abs_sub _ _).trans_lt ?_; rw [abs_of_pos p1]; exact hζ)
  have i3 := int ζ (by linarith)
  -- the integral over the shifted line
  have line : lineState (h + β.re) b ζ = -exp (2 * Real.pi * I * ζ * β) *
      (lineState h b (ζ + β) + lineState h b (ζ - β) - 2 * lineState h b ζ) := by
    have e1 : lineState (h + β.re) b ζ = ∫ y : ℝ, stateKernel b ζ ((h + y * I) + β) := by
      unfold lineState
      rw [← integral_add_right_eq_self (μ := volume) _ β.im]
      refine integral_congr_ae (Eventually.of_forall fun y => ?_)
      simp only
      congr 1
      conv_rhs => rw [← re_add_im β]
      push_cast; ring
    have ne : ∀ y : ℝ, exp (2 * Real.pi * I * β * (h + y * I)) ≠ 1 := by
      intro y hy
      obtain ⟨n, hn⟩ := exp_eq_one_iff.1 hy
      have h3 : (h + y * I : ℂ) = n * β⁻¹ := by
        have h2 : β * (h + y * I : ℂ) = n := mul_left_cancel₀ two_pi_I_ne_zero (by linear_combination hn)
        rw [← h2]; field_simp
      have h4 : h = n * β⁻¹.re := by
        have := congrArg re h3; simpa using this
      have hp : 0 < β⁻¹.re := by linarith
      have hn0 : (n : ℝ) < 0 := by
        by_contra hc; push_neg at hc; nlinarith
      have : (n : ℝ) ≤ -1 := by
        have : n < 0 := by exact_mod_cast hn0
        exact_mod_cast Int.le_sub_one_of_lt this
      nlinarith
    rw [e1]
    simp only [stateKernel_add hb hβ (ne _)]
    have i4 : Integrable fun y : ℝ => stateKernel b (ζ + β) (h + y * I) +
        stateKernel b (ζ - β) (h + y * I) := i1.add i2
    rw [integral_const_mul, integral_sub i4 (i3.const_mul 2), integral_add i1 i2,
      integral_const_mul]
    rfl
  have sub := lineState_sub hb h0 (by linarith : 0 < h + β.re) a1 a2 b1 b2 (ζ := ζ) (by linarith)
  have num := stateNumer_deriv_step hb β ζ
  have hE : exp (-(2 * Real.pi * I * ζ * β)) * exp (2 * Real.pi * I * ζ * β) = 1 := by
    rw [← exp_add, neg_add_cancel, exp_zero]
  unfold stateStrip
  rw [line] at sub
  linear_combination 2 * Real.pi * num - exp (-(2 * Real.pi * I * ζ * β)) * sub -
    (lineState h b (ζ + β) + lineState h b (ζ - β) - 2 * lineState h b ζ) * hE

end Complex.Faddeev
