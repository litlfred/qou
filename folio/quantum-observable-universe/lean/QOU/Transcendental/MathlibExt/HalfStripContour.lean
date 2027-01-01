import QOU.Transcendental.MathlibExt.HalfStripContour.AnalyticAtBroken
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Complex.Convex

/-!
# Continuation of a contour integral by a broken line

The chain: `IntegralHalfStrip`, `AnalyticAtIntegralExp`, `AnalyticAtBroken`, and this file.

`E(s) e^{ζs}` is integrated along a vertical line. For small `ζ` Cauchy's theorem in a half strip moves the
upper half of the line to the left. The new integral converges for more `ζ`, so it is the analytic
continuation. This is the standard way to continue a state integral past its strip of convergence.

Archimedean step: T3 eq_broken
-/

set_option autoImplicit false

namespace Complex.HalfStrip

open Set Filter Topology MeasureTheory

/-- **Continuation by a broken line.** If an entire function `G` equals the integral of `E(s) e^{ζs}` over
`Re s = b` near `ζ = 0`, then it equals the integral over the broken line wherever that converges. -/
theorem eq_broken {E G : ℂ → ℂ} {a b v C A B B' δ : ℝ} (hab : a ≤ b) (hA : 0 < A) (hB : 0 < B) (hB' : 0 < B')
    (hδ : 0 < δ) (hG : ∀ ζ, AnalyticAt ℂ G ζ)
    (hGE : ∀ ζ : ℂ, ‖ζ‖ < δ → G ζ = ∫ y : ℝ, E (b + y * I) * exp (ζ * (b + y * I)))
    (cb : Continuous fun y : ℝ => E (b + y * I))
    (dE : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → v ≤ s.im → DifferentiableAt ℂ E s)
    (hs : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → v ≤ s.im → ‖E s‖ ≤ C * Real.exp (-(B' * s.im)))
    (hb : ∀ y : ℝ, y ≤ v → ‖E (b + y * I)‖ ≤ C * Real.exp (A * y))
    (ha : ∀ y : ℝ, v < y → ‖E (a + y * I)‖ ≤ C * Real.exp (-(B * y)))
    {ζ : ℂ} (h1 : ζ.im < A) (h2 : -B < ζ.im) : G ζ = broken E a b v ζ := by
  have ca : ContinuousOn (fun y : ℝ => E (a + y * I)) (Ioi v) := fun y hy =>
    ((dE (a + y * I) (by simp) (by simpa using hab) (by simpa using (mem_Ioi.1 hy).le)).continuousAt.comp
      (f := fun y : ℝ => (a + y * I : ℂ)) (by fun_prop)).continuousWithinAt
  have cv : ContinuousOn (fun x : ℝ => E (x + v * I)) (Icc a b) := fun x hx =>
    ((dE (x + v * I) (by simpa using hx.1) (by simpa using hx.2) (by simp)).continuousAt.comp
      (f := fun x : ℝ => (x + v * I : ℂ)) (by fun_prop)).continuousWithinAt
  let S : Set ℂ := {ζ | ζ.im < A} ∩ {ζ | -B < ζ.im}
  have cS : IsPreconnected S := ((convex_halfSpace_im_lt A).inter (convex_halfSpace_im_gt (-B))).isPreconnected
  have m0 : (0 : ℂ) ∈ S := ⟨by simpa using hA, by simpa using hB⟩
  have near : ∀ᶠ ζ : ℂ in 𝓝 0, G ζ = broken E a b v ζ := by
    have hm : 0 < min δ (min (A / 2) (B' / 2)) := by positivity
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) hm] with ζ hζ
    rw [mem_ball_zero_iff, lt_min_iff, lt_min_iff] at hζ
    obtain ⟨z1, z2, z3⟩ := hζ
    have im1 := abs_le.1 (abs_im_le_norm ζ)
    have re1 := abs_re_le_norm ζ
    have re_eq : ∀ s : ℂ, (ζ * s).re = ζ.re * s.re - ζ.im * s.im := fun s => by simp
    obtain ⟨M, hM⟩ : ∃ M, M = ‖ζ‖ * (|a| + |b|) := ⟨_, rfl⟩
    have reb : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → ζ.re * s.re ≤ M := by
      intro s s1 s2
      have : |s.re| ≤ |a| + |b| := abs_le.2 ⟨by linarith [neg_abs_le a, abs_nonneg b], by linarith [le_abs_self b, abs_nonneg a]⟩
      calc _ ≤ |ζ.re * s.re| := le_abs_self _
        _ = |ζ.re| * |s.re| := abs_mul _ _
        _ ≤ _ := by rw [hM]; gcongr
    obtain ⟨-, i2, e⟩ := integral_halfStrip (f := fun s => E s * exp (ζ * s)) (a := a) (b := b) (v := v)
      (C := C * Real.exp (M + ‖ζ‖ * (2 * |v|))) (η := B' - ‖ζ‖) hab (by linarith [norm_nonneg ζ])
      (fun s s1 s2 s3 => (dE s s1 s2 s3).mul (by fun_prop))
      (fun s s1 s2 s3 => by
        rw [norm_mul, norm_exp, re_eq]
        calc _ ≤ C * Real.exp (-(B' * s.im)) * Real.exp (M + ‖ζ‖ * (2 * |v| + s.im)) := by
              refine mul_le_mul (hs s s1 s2 s3) (Real.exp_le_exp.2 ?_) (Real.exp_pos _).le
                ((norm_nonneg _).trans (hs s s1 s2 s3))
              have q : |s.im| ≤ 2 * |v| + s.im := by
                rcases abs_cases s.im with ⟨h, _⟩ | ⟨h, _⟩ <;> rcases abs_cases v with ⟨h', _⟩ | ⟨h', _⟩ <;> linarith
              have : -(ζ.im * s.im) ≤ ‖ζ‖ * (2 * |v| + s.im) := by
                calc _ ≤ |ζ.im * s.im| := neg_le_abs _
                  _ = |ζ.im| * |s.im| := abs_mul _ _
                  _ ≤ _ := by gcongr; exact abs_im_le_norm ζ
              linarith [reb s s1 s2]
          _ = _ := by rw [mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add]; ring_nf)
    have i1 : IntegrableOn (fun y : ℝ => E (b + y * I) * exp (ζ * (b + y * I))) (Iic v) := by
      have e : IntegrableOn (fun y : ℝ => C * Real.exp M * Real.exp ((A - ζ.im) * y)) (Iic v) :=
        (integrableOn_exp_mul_Iic (by linarith) v).const_mul _
      refine e.mono' (cb.mul (by fun_prop)).aestronglyMeasurable
        ((ae_restrict_iff' measurableSet_Iic).2 (Eventually.of_forall fun y hy => ?_))
      rw [norm_mul, norm_exp, re_eq]
      have r := reb (b + y * I) (by simpa using hab) (by simp)
      calc _ ≤ C * Real.exp (A * y) * Real.exp (M - ζ.im * y) := by
            refine mul_le_mul (hb y hy) (Real.exp_le_exp.2 ?_) (Real.exp_pos _).le ((norm_nonneg _).trans (hb y hy))
            simp at r ⊢; linarith
        _ = _ := by rw [mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add]; ring_nf
    rw [hGE ζ z1, broken, add_assoc, ← e]
    exact (intervalIntegral.integral_Iic_add_Ioi i1 i2).symm
  have aP : AnalyticOnNhd ℂ (broken E a b v) S := fun z hz => analyticAt_broken hab cb.continuousOn ca cv hb ha hz.1 hz.2
  exact AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq (fun z _ => hG z) aP cS m0 near ⟨h1, h2⟩

end Complex.HalfStrip
