import QOU.Transcendental.MathlibExt.CauchyHeine.LaplaceRotate
import QOU.Transcendental.MathlibExt.CauchyHeine.TemperedRay
import QOU.Transcendental.MathlibExt.CauchyHeine.DifferentiableHalfPlane
import QOU.Transcendental.MathlibExt.CauchyHeine.DifferentiableArc

/-!
# The Laplace integral of a sectorial function on the slit plane

One step of the chain in `FurtherSingularities.lean`.

The Laplace integral of `L` over `−ℝ₊` is defined for `Re δ > 0`. Turning the ray by a quarter turn in either direction, inside
the half plane where `L` is holomorphic, extends it to `Im δ < 0` and to `Im δ > 0`. Each turn adds the integral over
an arc, which is entire.

Archimedean step: T3 laplace_slit
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **One function on the slit plane for the Laplace integrals over `−ℝ₊`, `iℝ₊` and `−iℝ₊`.** -/
theorem laplace_slit {r C : ℝ} {K : ℕ} {L : ℂ → ℂ} (hr : 0 < r)
    (dL : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → DifferentiableAt ℂ L τ)
    (hC : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → ‖τ ^ K * L τ‖ ≤ C) :
    ∃ Φ k l : ℂ → ℂ, DifferentiableOn ℂ Φ slitPlane ∧ Differentiable ℂ k ∧ Differentiable ℂ l ∧
      (∀ δ : ℂ, 0 < δ.re → ∫ t in Ioc 0 r, L (-(t : ℂ)) * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) = Φ δ) ∧
      (∀ δ : ℂ, δ.im < 0 →
        ∫ t in Ioc 0 r, L (t * I) * (exp (-(I * δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) = -I * Φ δ + k δ) ∧
      ∀ δ : ℂ, 0 < δ.im →
        ∫ t in Ioc 0 r, L (t * -I) * (exp (-(-I * δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) = I * Φ δ + l δ := by
  have pi := Real.pi_pos
  have rc : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have arc : ∀ α β : ℝ, Real.pi / 2 ≤ α → α ≤ β → β ≤ 3 * Real.pi / 2 → ∃ A : ℂ → ℂ, Differentiable ℂ A ∧
      ∀ η, A η = ∫ θ in α..β, L (r * exp (θ * I)) *
        ((r * exp (θ * I))⁻¹ ^ 2 * exp (η * (r * exp (θ * I))⁻¹)) * (r * exp (θ * I) * I) := fun α β h1 h2 h3 => by
    refine ⟨_, differentiable_arc hr h2 fun θ hθ => dL _ ?_ ?_ ?_, fun _ => rfl⟩
    · exact mul_ne_zero rc (exp_ne_zero _)
    · rw [norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real, Real.norm_of_nonneg hr.le]
    · rw [re_ofReal_mul, exp_ofReal_mul_I_re]
      exact mul_nonpos_of_nonneg_of_nonpos hr.le
        (Real.cos_nonpos_of_pi_div_two_le_of_le (h1.trans hθ.1) (by linarith [hθ.2]))
  obtain ⟨A1, dA1, hA1⟩ := arc (Real.pi / 2) Real.pi le_rfl (by linarith) (by linarith)
  obtain ⟨A2, dA2, hA2⟩ := arc Real.pi (3 * Real.pi / 2) (by linarith) (by linarith) le_rfl
  obtain ⟨P, dP, hP⟩ : ∃ P : ℂ → ℂ, DifferentiableOn ℂ P {δ | 0 < δ.re} ∧
      ∀ δ, P δ = ∫ t in Ioc 0 r, L (-(t : ℂ)) * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := by
    obtain ⟨m, g⟩ := tempered_ray (u := -1) (by simp) (by simp) dL hC
    refine ⟨_, differentiableOn_halfPlane m g, fun δ => ?_⟩
    simp only [mul_neg_one]
  obtain ⟨X, dX, hX⟩ : ∃ X : ℂ → ℂ, DifferentiableOn ℂ X {δ | δ.im < 0} ∧
      ∀ δ, X δ = ∫ t in Ioc 0 r, L (t * I) * (exp (-(I * δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := by
    obtain ⟨m, g⟩ := tempered_ray (u := I) (by simp) (by simp) dL hC
    refine ⟨_, (differentiableOn_halfPlane m g).comp (s := {δ : ℂ | δ.im < 0}) (f := fun δ : ℂ => I * δ)
      (by fun_prop) fun δ hδ => ?_, fun _ => rfl⟩
    simpa using hδ
  obtain ⟨Y, dY, hY⟩ : ∃ Y : ℂ → ℂ, DifferentiableOn ℂ Y {δ | 0 < δ.im} ∧
      ∀ δ, Y δ = ∫ t in Ioc 0 r, L (t * -I) * (exp (-(-I * δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := by
    obtain ⟨m, g⟩ := tempered_ray (u := -I) (by simp) (by simp) dL hC
    refine ⟨_, (differentiableOn_halfPlane m g).comp (s := {δ : ℂ | 0 < δ.im}) (f := fun δ : ℂ => -I * δ)
      (by fun_prop) fun δ hδ => ?_, fun _ => rfl⟩
    simpa using hδ
  have eI : exp (((Real.pi / 2 : ℝ) : ℂ) * I) = I := by push_cast; exact exp_pi_div_two_mul_I
  have eJ : exp (((3 * Real.pi / 2 : ℝ) : ℂ) * I) = -I := by
    rw [show (((3 * Real.pi / 2 : ℝ) : ℂ) * I) = Real.pi * I + ((Real.pi / 2 : ℝ) : ℂ) * I by push_cast; ring,
      Complex.exp_add, eI, exp_pi_mul_I]; ring
  have eP : ∀ δ, ∫ t in Ioc 0 r, L (t * -1) * (((t : ℂ) * -1)⁻¹ ^ 2 * exp (δ * ((t : ℂ) * -1)⁻¹)) * -1 = -P δ :=
    fun δ => by
      rw [hP, ← integral_neg]
      refine integral_congr_ae (Eventually.of_forall fun t => ?_)
      simp only
      rw [show (t : ℂ) * -1 = -(t : ℂ) from mul_neg_one _, inv_neg, neg_sq, mul_neg δ (t : ℂ)⁻¹]; ring
  -- a quarter turn to `iℝ₊`
  have r1 : ∀ δ : ℂ, 0 < δ.re → δ.im < 0 → X δ = -I * (P δ + A1 δ) := fun δ h1 h2 => by
    have rot := laplace_rotate (α := Real.pi / 2) (β := Real.pi) (m := min δ.re (-δ.im)) (η := δ) hr
      (lt_min h1 (by linarith)) le_rfl (by linarith) (by linarith) dL hC fun θ hθ => by
        have c := Real.cos_nonpos_of_pi_div_two_le_of_le hθ.1 (by linarith [hθ.2])
        have s := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith [hθ.1]) hθ.2
        have m1 := min_le_left δ.re (-δ.im)
        have m2 := min_le_right δ.re (-δ.im)
        have m0 : 0 < min δ.re (-δ.im) := lt_min h1 (by linarith)
        have u := Real.sin_sq_add_cos_sq θ
        have w : 1 ≤ Real.sin θ - Real.cos θ := by nlinarith
        nlinarith
    rw [eI, exp_pi_mul_I, intervalIntegral.integral_of_le hr.le, intervalIntegral.integral_of_le hr.le, eP, ← hA1] at rot
    have e1 : ∫ t in Ioc 0 r, L (t * I) * (((t : ℂ) * I)⁻¹ ^ 2 * exp (δ * ((t : ℂ) * I)⁻¹)) * I = -I * X δ := by
      rw [hX, ← integral_const_mul]
      refine integral_congr_ae (Eventually.of_forall fun t => ?_)
      simp only
      rw [mul_inv, inv_I, show δ * ((t : ℂ)⁻¹ * -I) = -(I * δ * (t : ℂ)⁻¹) by ring, mul_pow, neg_sq, I_sq]
      ring
    rw [e1] at rot
    linear_combination I * rot + X δ * I_sq
  -- a quarter turn to `−iℝ₊`
  have r2 : ∀ δ : ℂ, 0 < δ.re → 0 < δ.im → Y δ = I * (P δ - A2 δ) := fun δ h1 h2 => by
    have rot := laplace_rotate (α := Real.pi) (β := 3 * Real.pi / 2) (m := min δ.re δ.im) (η := δ) hr
      (lt_min h1 h2) (by linarith) (by linarith) le_rfl dL hC fun θ hθ => by
        have c := Real.cos_nonpos_of_pi_div_two_le_of_le (by linarith [hθ.1] : Real.pi / 2 ≤ θ) (by linarith [hθ.2])
        have s : Real.sin θ ≤ 0 := by
          have := Real.sin_nonneg_of_nonneg_of_le_pi (x := θ - Real.pi) (by linarith [hθ.1]) (by linarith [hθ.2])
          rw [Real.sin_sub_pi] at this; linarith
        have m1 := min_le_left δ.re δ.im
        have m2 := min_le_right δ.re δ.im
        have m0 : 0 < min δ.re δ.im := lt_min h1 h2
        have u := Real.sin_sq_add_cos_sq θ
        have w : 1 ≤ -Real.sin θ - Real.cos θ := by nlinarith
        nlinarith
    rw [eJ, exp_pi_mul_I, intervalIntegral.integral_of_le hr.le, intervalIntegral.integral_of_le hr.le, eP, ← hA2] at rot
    have e1 : ∫ t in Ioc 0 r, L (t * -I) * (((t : ℂ) * -I)⁻¹ ^ 2 * exp (δ * ((t : ℂ) * -I)⁻¹)) * -I = I * Y δ := by
      rw [hY, ← integral_const_mul]
      refine integral_congr_ae (Eventually.of_forall fun t => ?_)
      simp only
      rw [mul_inv, inv_neg, inv_I, neg_neg, show δ * ((t : ℂ)⁻¹ * I) = -(-I * δ * (t : ℂ)⁻¹) by ring, mul_pow, I_sq]
      ring
    rw [e1] at rot
    linear_combination I * rot + Y δ * I_sq
  obtain ⟨Φ, hΦ⟩ : ∃ Φ : ℂ → ℂ, Φ = fun δ => if 0 < δ.re then P δ else
      if δ.im < 0 then I * X δ - A1 δ else -I * Y δ + A2 δ := ⟨_, rfl⟩
  have Φ0 : ∀ δ : ℂ, 0 < δ.re → Φ δ = P δ := fun δ h => by simp only [hΦ, if_pos h]
  have Φ1 : ∀ δ : ℂ, δ.im < 0 → Φ δ = I * X δ - A1 δ := fun δ h => by
    by_cases h0 : 0 < δ.re
    · rw [Φ0 δ h0, r1 δ h0 h]; linear_combination (P δ + A1 δ) * I_sq
    · simp only [hΦ, if_neg h0, if_pos h]
  have Φ2 : ∀ δ : ℂ, 0 < δ.im → Φ δ = -I * Y δ + A2 δ := fun δ h => by
    by_cases h0 : 0 < δ.re
    · rw [Φ0 δ h0, r2 δ h0 h]; linear_combination (P δ - A2 δ) * I_sq
    · simp only [hΦ, if_neg h0, if_neg h.not_gt]
  refine ⟨Φ, fun δ => -I * A1 δ, fun δ => -I * A2 δ, fun δ hδ => ?_, dA1.const_mul _, dA2.const_mul _,
    fun δ h => by rw [← hP, Φ0 δ h], fun δ h => ?_, fun δ h => ?_⟩
  · rcases hδ with h | h
    · have o := (isOpen_lt continuous_const continuous_re).mem_nhds h
      refine (((dP δ h).differentiableAt o).congr_of_eventuallyEq ?_).differentiableWithinAt
      filter_upwards [o] with x hx using Φ0 x hx
    · rcases lt_or_gt_of_ne h with h | h
      · have o := (isOpen_lt continuous_im continuous_const).mem_nhds h
        refine ((((dX δ h).differentiableAt o).const_mul I |>.sub (dA1 δ)).congr_of_eventuallyEq
          ?_).differentiableWithinAt
        filter_upwards [o] with x hx using Φ1 x hx
      · have o := (isOpen_lt continuous_const continuous_im).mem_nhds h
        refine ((((dY δ h).differentiableAt o).const_mul (-I) |>.add (dA2 δ)).congr_of_eventuallyEq
          ?_).differentiableWithinAt
        filter_upwards [o] with x hx using Φ2 x hx
  · rw [← hX, Φ1 δ h]; linear_combination X δ * I_sq
  · rw [← hY, Φ2 δ h]; linear_combination Y δ * I_sq

end Complex.CauchyHeine
