import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowLineSub
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelAdd
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelZeta
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.NormQLt

/-!
# The difference equations of the integral

One step of `PowerStateIntegral.lean`.

Shift the line by `β = b` or `b⁻¹`. The shifted integrand is a combination of integrands with four neighbouring parameters, and the line passes only the pole at `0`.

Archimedean step: T3 powLine_step
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e)

/-- **The difference equations of the integral on a line to the left of the pole.** -/
theorem powLine_step {A D : ℕ} (hAD : A + D = 3) {b β ζ : ℂ} (hb : 0 < b.re) (hβ : β = b ∨ β = b⁻¹) {h : ℝ}
    (h0 : h < 0) (a1 : -b.re < h) (a2 : -b⁻¹.re < h) (b1 : h + β.re < b.re) (b2 : h + β.re < b⁻¹.re)
    (s0 : InStrip A D h b (ζ - A * β)) (s1 : InStrip A D h b (ζ + (1 - A) * β))
    (s2 : InStrip A D h b (ζ + (2 - A) * β)) (s3 : InStrip A D h b (ζ + (3 - A) * β)) :
    powLine A D h b (ζ - A * β) - 3 * powLine A D h b (ζ + (1 - A) * β) + 3 * powLine A D h b (ζ + (2 - A) * β) -
      powLine A D h b (ζ + (3 - A) * β) =
      (-1) ^ A * e (-(ζ * β)) * (powLine A D h b ζ + 2 * Real.pi * coef2 (powNumer A D b ζ)) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have hβ0 : β ≠ 0 := by rcases hβ with rfl | rfl; exacts [hb0, inv_ne_zero hb0]
  have hβr : 0 < β.re ∧ -β.re < h ∧ -β⁻¹.re < h := by
    rcases hβ with rfl | rfl
    · exact ⟨hb, a1, a2⟩
    · rw [inv_inv]; exact ⟨hbi, a2, a1⟩
  obtain ⟨p1, p2, p3⟩ := hβr
  have g0 := goodLine_left hb h0 a1 a2
  have int : ∀ ξ : ℂ, InStrip A D h b ξ → Integrable fun y : ℝ => powKernel A D b ξ (h + y * I) := by
    intro ξ hξ
    obtain ⟨η, hη, C, hC⟩ := powKernel_bound hb0 g0 hξ
    refine ((RamanujanMaster.integrable_exp_neg_mul_abs hη).const_mul C).mono'
      (Continuous.aestronglyMeasurable (continuous_iff_continuousAt.2 fun y => ?_))
      (Eventually.of_forall hC.self_of_nhds)
    exact ContinuousAt.comp (g := fun q : ℂ × ℂ × ℂ => powKernel A D q.2.1 q.1 q.2.2)
      (f := fun y : ℝ => (ξ, b, (h + y * I : ℂ)))
      (powKernel_analyticAt hb (g0.2.self_of_nhds y)).continuousAt (by fun_prop)
  have i0 := int _ s0
  have i1 := int _ s1
  have i2 := int _ s2
  have i3 := int _ s3
  -- the integral over the shifted line
  have line : powLine A D (h + β.re) b ζ = (-1) ^ A * exp (2 * Real.pi * I * ζ * β) *
      (powLine A D h b (ζ - A * β) - 3 * powLine A D h b (ζ + (1 - A) * β) +
        3 * powLine A D h b (ζ + (2 - A) * β) - powLine A D h b (ζ + (3 - A) * β)) := by
    have e1 : powLine A D (h + β.re) b ζ = ∫ y : ℝ, powKernel A D b ζ ((h + y * I) + β) := by
      unfold powLine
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
    simp only [powKernel_add hAD hb hβ (ne _), mul_assoc _ (_ * _) (powKernel A D b ζ _),
      ← powKernel_zeta A D b β ζ]
    have i01 : Integrable fun y : ℝ => powKernel A D b (ζ - A * β) (h + y * I) -
        3 * powKernel A D b (ζ + (1 - A) * β) (h + y * I) := i0.sub (i1.const_mul 3)
    have i012 : Integrable fun y : ℝ => powKernel A D b (ζ - A * β) (h + y * I) -
        3 * powKernel A D b (ζ + (1 - A) * β) (h + y * I) +
          3 * powKernel A D b (ζ + (2 - A) * β) (h + y * I) := i01.add (i2.const_mul 3)
    rw [integral_const_mul, integral_sub i012 i3, integral_add i01 (i2.const_mul 3), integral_sub i0
      (i1.const_mul 3), integral_const_mul, integral_const_mul]
    rfl
  -- the shifted line lies in its strip
  have Ac : (A : ℝ) = 3 - D := by rw [← Nat.cast_ofNat, ← hAD]; push_cast; ring
  have right : InStrip A D (h + β.re) b ζ := by
    obtain ⟨u0, -⟩ := s0
    obtain ⟨-, v3⟩ := s3
    have r0 : (ζ - A * β).re = ζ.re - A * β.re := by simp
    have r3 : (ζ + (3 - A) * β).re = ζ.re + (3 - A) * β.re := by simp
    rw [r0] at u0
    rw [r3] at v3
    constructor
    · linarith
    · rw [Ac] at v3; linarith
  have sub := powLine_sub hAD hb h0 (by linarith : 0 < h + β.re) a1 a2 b1 b2 right
  have hE : e (-(ζ * β)) * exp (2 * Real.pi * I * ζ * β) = 1 := by
    unfold e; rw [← exp_add, ← exp_zero]; congr 1; ring
  have sg : ((-1 : ℂ) ^ A) * (-1) ^ A = 1 := by rw [← mul_pow]; norm_num
  rw [line] at sub
  generalize powLine A D h b (ζ - A * β) - 3 * powLine A D h b (ζ + (1 - A) * β) +
        3 * powLine A D h b (ζ + (2 - A) * β) - powLine A D h b (ζ + (3 - A) * β) = S at *
  linear_combination ((-1) ^ A * e (-(ζ * β))) * sub - S * ((-1) ^ A * (-1) ^ A) * hE - S * sg

end Complex.Faddeev
