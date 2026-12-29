import Mathlib.MeasureTheory.Function.StronglyMeasurable.AEStronglyMeasurable
import Mathlib.MeasureTheory.Integral.IntegrableOn
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MathlibExt.CauchyHeine.Defs

/-!
# The weights of the boundary integral decay exponentially

One step of the chain in `CauchyHeine.lean`.

On each of the six pieces the weight times `e^{A_i/|p|}` is integrable, and `|1 + t/p| ≥ 1/2` for
`0 < t ≤ r/2`.

Archimedean step: T3 pieces
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set

/-- **The six pieces have exponentially decaying weights** and stay away from the points `−t`. -/
theorem pieces {r A a : ℝ} {L U D : ℂ → ℂ} (S : Sectors r A a L U D) (i : Fin 6) :
    AEStronglyMeasurable (wt r L U D i) (volume.restrict (dom r i)) ∧
      AEStronglyMeasurable (fun x => (node r i x)⁻¹) (volume.restrict (dom r i)) ∧
      Integrable (fun x => ‖wt r L U D i x‖ * Real.exp (rate A a i * ‖(node r i x)⁻¹‖))
        (volume.restrict (dom r i)) ∧
      ∀ t ∈ Ioc 0 (r / 2), ∀ᵐ x ∂volume.restrict (dom r i), 1 / 2 ≤ ‖1 + t * (node r i x)⁻¹‖ := by
  have hr := S.r_pos
  have md : ∀ i, MeasurableSet (dom r i) := fun i => by
    fin_cases i <;> exact measurableSet_Ioc
  have pn : ∀ θ : ℝ, ‖(r : ℂ) * exp (θ * I)‖ = r := fun θ => by
    rw [norm_mul, norm_exp_ofReal_mul_I, norm_real, Real.norm_of_nonneg hr.le, mul_one]
  have p0 : ∀ θ : ℝ, (r : ℂ) * exp (θ * I) ≠ 0 := fun θ => by
    rw [← norm_pos_iff, pn]; exact hr
  have pre : ∀ θ : ℝ, ((r : ℂ) * exp (θ * I)).re = r * Real.cos θ := fun θ => by
    rw [re_ofReal_mul, exp_ofReal_mul_I_re]
  have pim : ∀ θ : ℝ, ((r : ℂ) * exp (θ * I)).im = r * Real.sin θ := fun θ => by
    rw [im_ofReal_mul, exp_ofReal_mul_I_im]
  -- the arcs
  have arc : ∀ (f : ℂ → ℂ) (B x y : ℝ), (∀ θ ∈ Icc x y, DifferentiableAt ℂ f (r * exp (θ * I))) →
      AEStronglyMeasurable (fun θ : ℝ => f (r * exp (θ * I)) * (r * exp (θ * I) * I))
        (volume.restrict (Ioc x y)) ∧
      AEStronglyMeasurable (fun θ : ℝ => ((r : ℂ) * exp (θ * I))⁻¹) (volume.restrict (Ioc x y)) ∧
      Integrable (fun θ : ℝ => ‖f (r * exp (θ * I)) * (r * exp (θ * I) * I)‖ *
        Real.exp (B * ‖((r : ℂ) * exp (θ * I))⁻¹‖)) (volume.restrict (Ioc x y)) ∧
      ∀ t ∈ Ioc 0 (r / 2), ∀ᵐ θ : ℝ ∂volume.restrict (Ioc x y),
        1 / 2 ≤ ‖1 + t * ((r : ℂ) * exp (θ * I))⁻¹‖ := by
    intro f B x y hf
    have c1 : ContinuousOn (fun θ : ℝ => f (r * exp (θ * I)) * (r * exp (θ * I) * I)) (Icc x y) :=
      fun θ hθ => (((hf θ hθ).continuousAt.comp (f := fun θ : ℝ => (r : ℂ) * exp (θ * I))
        (by fun_prop)).mul (by fun_prop)).continuousWithinAt
    refine ⟨(c1.mono Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc,
      Continuous.aestronglyMeasurable (Continuous.inv₀ (by fun_prop) p0), ?_, fun t ht => ?_⟩
    · simp only [norm_inv, pn]
      exact ((c1.norm.mul continuousOn_const).integrableOn_Icc).mono_set Ioc_subset_Icc_self
    · refine Filter.Eventually.of_forall fun θ => ?_
      have h1 : ‖(t : ℂ) * ((r : ℂ) * exp (θ * I))⁻¹‖ ≤ 1 / 2 := by
        rw [norm_mul, norm_inv, pn, norm_real, Real.norm_of_nonneg ht.1.le, ← div_eq_mul_inv,
          div_le_iff₀ hr]
        linarith [ht.2]
      have h2 := norm_sub_norm_le (1 : ℂ) (-(t * ((r : ℂ) * exp (θ * I))⁻¹))
      rw [norm_one, norm_neg, sub_neg_eq_add] at h2
      linarith
  -- the rays
  have ray : ∀ (g : ℝ → ℂ) (u : ℂ) (B C : ℝ), ‖u‖ = 1 → 0 ≤ (u⁻¹).re → ContinuousOn g (Ioc 0 r) →
      (∀ t ∈ Ioc 0 r, ‖g t‖ ≤ C * Real.exp (-(B / t))) →
      AEStronglyMeasurable g (volume.restrict (Ioc 0 r)) ∧
      AEStronglyMeasurable (fun t : ℝ => ((t : ℂ) * u)⁻¹) (volume.restrict (Ioc 0 r)) ∧
      Integrable (fun t : ℝ => ‖g t‖ * Real.exp (B * ‖((t : ℂ) * u)⁻¹‖))
        (volume.restrict (Ioc 0 r)) ∧
      ∀ t ∈ Ioc 0 (r / 2), ∀ᵐ x : ℝ ∂volume.restrict (Ioc 0 r),
        1 / 2 ≤ ‖1 + t * ((x : ℂ) * u)⁻¹‖ := by
    intro g u B C hu hu' hg hC
    have m1 := hg.aestronglyMeasurable (μ := volume) measurableSet_Ioc
    have m2 : AEStronglyMeasurable (fun t : ℝ => ((t : ℂ) * u)⁻¹) (volume.restrict (Ioc 0 r)) :=
      (Measurable.inv (by fun_prop)).aestronglyMeasurable
    refine ⟨m1, m2, ?_, fun t ht => ?_⟩
    · refine (integrable_const C).mono' (m1.norm.mul
        (Real.continuous_exp.comp_aestronglyMeasurable (m2.norm.const_mul B)))
        ((ae_restrict_iff' measurableSet_Ioc).2 (Filter.Eventually.of_forall fun t ht => ?_))
      have h1 : ‖((t : ℂ) * u)⁻¹‖ = t⁻¹ := by
        rw [norm_inv, norm_mul, hu, mul_one, norm_real, Real.norm_of_nonneg ht.1.le]
      rw [Real.norm_of_nonneg (by positivity), h1]
      calc _ ≤ C * Real.exp (-(B / t)) * Real.exp (B * t⁻¹) := by gcongr; exact hC t ht
        _ = C := by rw [mul_assoc, ← Real.exp_add, div_eq_mul_inv, neg_add_cancel, Real.exp_zero, mul_one]
    · refine (ae_restrict_iff' measurableSet_Ioc).2 (Filter.Eventually.of_forall fun x hx => ?_)
      have h1 : (1 + (t : ℂ) * ((x : ℂ) * u)⁻¹).re = 1 + t * x⁻¹ * (u⁻¹).re := by
        rw [mul_inv, ← ofReal_inv, ← mul_assoc, ← ofReal_mul, add_re, one_re, re_ofReal_mul]
      have h2 : 0 ≤ t * x⁻¹ * (u⁻¹).re := by
        have := ht.1.le; have := (inv_pos.2 hx.1).le; positivity
      have h3 := re_le_norm (1 + (t : ℂ) * ((x : ℂ) * u)⁻¹)
      linarith
  have co : ∀ (f : ℂ → ℂ) (u : ℂ), (∀ t ∈ Ioc 0 r, DifferentiableAt ℂ f (t * u)) →
      ContinuousOn (fun t : ℝ => f (t * u)) (Ioc 0 r) := fun f u hf t ht =>
    ((hf t ht).continuousAt.comp (f := fun t : ℝ => (t : ℂ) * u) (by fun_prop)).continuousWithinAt
  have q0 : ∀ t ∈ Ioc 0 r, (t : ℂ) ≠ 0 := fun t ht => by exact_mod_cast ht.1.ne'
  have qn : ∀ t ∈ Ioc 0 r, ‖(t : ℂ)‖ ≤ r := fun t ht => by
    rw [norm_real, Real.norm_of_nonneg ht.1.le]; exact ht.2
  have pi := Real.pi_pos
  fin_cases i
  · refine arc L A _ _ fun θ hθ => S.diffL _ (p0 θ) (pn θ).le ?_
    rw [pre]
    exact mul_nonpos_of_nonneg_of_nonpos hr.le
      (Real.cos_nonpos_of_pi_div_two_le_of_le hθ.1 (by linarith [hθ.2]))
  · refine arc U A _ _ fun θ hθ => S.diffU _ (p0 θ) (pn θ).le ?_ ?_
    · rw [pre]; exact mul_nonneg hr.le (Real.cos_nonneg_of_mem_Icc ⟨by linarith [hθ.1], hθ.2⟩)
    · rw [pim]; exact mul_nonneg hr.le (Real.sin_nonneg_of_nonneg_of_le_pi hθ.1 (by linarith [hθ.2]))
  · refine arc D A _ _ fun θ hθ => S.diffD _ (p0 θ) (pn θ).le ?_ ?_
    · rw [pre]; exact mul_nonneg hr.le (Real.cos_nonneg_of_mem_Icc ⟨hθ.1, by linarith [hθ.2]⟩)
    · rw [pim]; exact mul_nonpos_of_nonneg_of_nonpos hr.le
        (Real.sin_nonpos_of_nonpos_of_neg_pi_le hθ.2 (by linarith [hθ.1]))
  · obtain ⟨C, hC⟩ := S.jumpI
    refine ray (fun t => (L (t * I) - U (t * I)) * I) I A C (by simp) (by simp) ?_ fun t ht => ?_
    · refine ((co L I fun t ht => S.diffL _ (mul_ne_zero (q0 t ht) I_ne_zero) ?_ (by simp)).sub
        (co U I fun t ht => S.diffU _ (mul_ne_zero (q0 t ht) I_ne_zero) ?_ (by simp)
          (by simpa using ht.1.le))).mul continuousOn_const <;>
      · rw [norm_mul, norm_I, mul_one]; exact qn t ht
    · rw [norm_mul, norm_I, mul_one]; exact hC t ht
  · obtain ⟨C, hC⟩ := S.jumpNegI
    have e : ∀ t : ℝ, -((t : ℂ) * I) = t * -I := fun t => by ring
    have := ray (fun t => (D (t * -I) - L (t * -I)) * -I) (-I) A C (by simp) (by simp) ?_ fun t ht => ?_
    · simp only [← e] at this; exact this
    · refine ((co D (-I) fun t ht => S.diffD _ (mul_ne_zero (q0 t ht) (neg_ne_zero.2 I_ne_zero)) ?_
        (by simp) (by simpa using ht.1.le)).sub
        (co L (-I) fun t ht => S.diffL _ (mul_ne_zero (q0 t ht) (neg_ne_zero.2 I_ne_zero)) ?_
          (by simp))).mul continuousOn_const <;>
      · rw [norm_mul, norm_neg, norm_I, mul_one]; exact qn t ht
    · rw [norm_mul, norm_neg, norm_I, mul_one, ← e]; exact hC t ht
  · obtain ⟨C, hC⟩ := S.jumpPos
    have := ray (fun t => U (t * 1) - D (t * 1)) 1 a C (by simp) (by simp) ?_ fun t ht => ?_
    · simp only [mul_one] at this; exact this
    · exact (co U 1 fun t ht => S.diffU _ (by simpa using ht.1.ne') (by simpa using qn t ht)
        (by simpa using ht.1.le) (by simp)).sub
        (co D 1 fun t ht => S.diffD _ (by simpa using ht.1.ne') (by simpa using qn t ht)
          (by simpa using ht.1.le) (by simp))
    · simpa only [mul_one] using hC t ht

end Complex.CauchyHeine
