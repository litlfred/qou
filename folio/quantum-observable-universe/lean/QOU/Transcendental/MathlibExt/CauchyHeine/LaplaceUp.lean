import QOU.Transcendental.MathlibExt.CauchyHeine.LaplaceRotate
import QOU.Transcendental.MathlibExt.CauchyHeine.DifferentiableArc
import QOU.Transcendental.MathlibExt.CauchyHeine.DifferentiableHalfPlane
import QOU.Transcendental.MathlibExt.CauchyHeine.EqOfQuarter
import QOU.Transcendental.MathlibExt.CauchyHeine.TemperedRay
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# The Laplace integral over the upper imaginary axis

One step of the chain in `FurtherSingularities.lean`.

Rotate the ray from `iℝ₊` to `−ℝ₊`. The arc is entire in the parameter, and on `−ℝ₊` the singularity is
known. This works for `Re η > 0`, `Im η < 0`, and the identity theorem gives the lower half disc.

Archimedean step: T3 laplace_up
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The singularity at `0` of the Laplace integral of `L` over `iℝ₊`.** -/
theorem laplace_up {r s₀ C : ℝ} {K : ℕ} {L B h : ℂ → ℂ} {a₀ : ℂ} (hr : 0 < r) (hs : 0 < s₀)
    (dL : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → DifferentiableAt ℂ L τ)
    (hC : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → ‖τ ^ K * L τ‖ ≤ C)
    (dB : DifferentiableOn ℂ B (Metric.ball 0 s₀)) (dh : DifferentiableOn ℂ h (Metric.ball 0 s₀))
    (loc : ∀ δ ∈ Metric.ball (0 : ℂ) s₀, 0 < δ.re →
      ∫ t in Ioc 0 r, L (-(t : ℂ)) * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) = a₀ / δ + B δ * log δ + h δ) :
    ∃ k : ℂ → ℂ, DifferentiableOn ℂ k (Metric.ball 0 s₀) ∧ ∀ η ∈ Metric.ball (0 : ℂ) s₀, η.im < 0 →
      ∫ t in Ioc 0 r, L (t * I) * (exp (-(I * η * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
        -I * (a₀ / η + B η * log η) + k η := by
  have pi := Real.pi_pos
  obtain ⟨A, hA⟩ : ∃ A : ℂ → ℂ, A = fun η : ℂ => ∫ θ in (Real.pi / 2)..Real.pi, L (r * exp (θ * I)) *
      ((r * exp (θ * I))⁻¹ ^ 2 * exp (η * (r * exp (θ * I))⁻¹)) * (r * exp (θ * I) * I) := ⟨_, rfl⟩
  have dA : Differentiable ℂ A := by
    rw [hA]
    refine differentiable_arc hr (by linarith) fun θ hθ => dL _ ?_ ?_ ?_
    · exact mul_ne_zero (by exact_mod_cast hr.ne') (exp_ne_zero _)
    · rw [norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real, Real.norm_of_nonneg hr.le]
    · rw [re_ofReal_mul, exp_ofReal_mul_I_re]
      exact mul_nonpos_of_nonneg_of_nonpos hr.le
        (Real.cos_nonpos_of_pi_div_two_le_of_le hθ.1 (by linarith [hθ.2]))
  refine ⟨fun η => -I * (h η + A η), (dh.add dA.differentiableOn).const_mul _, ?_⟩
  refine eq_of_quarter (σ := 1) hs (by simp) ?_ ?_ fun η hη him hre => ?_
  · obtain ⟨m, g⟩ := tempered_ray (u := I) (by simp) (by simp) dL hC
    refine ((differentiableOn_halfPlane m g).comp (f := fun η : ℂ => I * η) (by fun_prop) fun η hη => ?_).mono
      inter_subset_right
    simpa using hη
  · have sl : ∀ η ∈ Metric.ball (0 : ℂ) s₀ ∩ {η | η.im < 0}, η ∈ slitPlane := fun η hη => Or.inr hη.2.ne
    have d1 : DifferentiableOn ℂ (fun η : ℂ => a₀ / η) (Metric.ball (0 : ℂ) s₀ ∩ {η | η.im < 0}) := fun η hη =>
      ((differentiableAt_const a₀).div differentiableAt_id (slitPlane_ne_zero (sl η hη))).differentiableWithinAt
    have d2 : DifferentiableOn ℂ log (Metric.ball (0 : ℂ) s₀ ∩ {η | η.im < 0}) := fun η hη =>
      (differentiableAt_log (sl η hη)).differentiableWithinAt
    exact ((d1.add ((dB.mono inter_subset_left).mul d2)).const_mul _).add
      (((dh.add dA.differentiableOn).const_mul _).mono inter_subset_left)
  · rw [one_mul] at hre
    have rot := laplace_rotate (α := Real.pi / 2) (β := Real.pi) (m := min η.re (-η.im)) (η := η) hr
      (lt_min hre (by linarith)) le_rfl (by linarith) (by linarith) dL hC fun θ hθ => by
        have c := Real.cos_nonpos_of_pi_div_two_le_of_le hθ.1 (by linarith [hθ.2])
        have s := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith [hθ.1]) hθ.2
        have m1 := min_le_left η.re (-η.im)
        have m2 := min_le_right η.re (-η.im)
        have m0 : 0 < min η.re (-η.im) := lt_min hre (by linarith)
        have u := Real.sin_sq_add_cos_sq θ
        have w : 1 ≤ Real.sin θ - Real.cos θ := by nlinarith
        nlinarith
    have eI : exp (((Real.pi / 2 : ℝ) : ℂ) * I) = I := by push_cast; exact exp_pi_div_two_mul_I
    rw [eI, exp_pi_mul_I, intervalIntegral.integral_of_le hr.le, intervalIntegral.integral_of_le hr.le] at rot
    have e1 : ∫ t in Ioc 0 r, L (t * I) * (((t : ℂ) * I)⁻¹ ^ 2 * exp (η * ((t : ℂ) * I)⁻¹)) * I =
        -I * ∫ t in Ioc 0 r, L (t * I) * (exp (-(I * η * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := by
      rw [← integral_const_mul]
      refine integral_congr_ae (Eventually.of_forall fun t => ?_)
      simp only
      rw [mul_inv, inv_I, show η * ((t : ℂ)⁻¹ * -I) = -(I * η * (t : ℂ)⁻¹) by ring, mul_pow, neg_sq, I_sq]
      ring
    have e2 : ∫ t in Ioc 0 r, L (t * -1) * (((t : ℂ) * -1)⁻¹ ^ 2 * exp (η * ((t : ℂ) * -1)⁻¹)) * -1 =
        -(a₀ / η + B η * log η + h η) := by
      rw [← loc η hη hre, ← integral_neg]
      refine integral_congr_ae (Eventually.of_forall fun t => ?_)
      simp only
      rw [show (t : ℂ) * -1 = -(t : ℂ) from mul_neg_one _, inv_neg, neg_sq, mul_neg η (t : ℂ)⁻¹]; ring
    rw [e1, e2] at rot
    have hA' : A η = _ := congrFun hA η
    simp only at hA'
    rw [← hA'] at rot
    linear_combination I * rot - (∫ t in Ioc 0 r, L (t * I) * (exp (-(I * η * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) * -I_sq

end Complex.CauchyHeine
