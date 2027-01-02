import QOU.Transcendental.MathlibExt.CauchyHeine.HalfPlaneOfRate

/-!
# The Laplace integral of a jump that is a finite sum of shifted terms

One step of the chain in `SeveralSaddles.lean`.

Each term of the jump is a function on the ray times `e^{ic/t}`. The factor moves the parameter of the Laplace
integral by `c`. The remainder of rate `W` is holomorphic below height `W`.

Archimedean step: T3 shifted_pieces
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The Laplace integral of a jump that is a finite sum of shifted terms**, for any finite family of functions. -/
theorem shifted_pieces {ι : Type*} (J : Finset ι) {r W : ℝ} {V : ℝ → ℂ} {f : ι → ℝ → ℂ} {p c : ι → ℂ}
    (mV : AEStronglyMeasurable V (volume.restrict (Ioc 0 r)))
    (mf : ∀ j, AEStronglyMeasurable (f j) (volume.restrict (Ioc 0 r)))
    (gf : ∀ j, ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖f j t‖ ≤ C * Real.exp (ε / t))
    (jump : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ t ∈ Ioc 0 r,
      ‖V t - ∑ j ∈ J, p j * (exp (I * c j * (t : ℂ)⁻¹) * f j t)‖ ≤ C * Real.exp ((ε - W) / t)) :
    ∃ H : ℂ → ℂ, DifferentiableOn ℂ H {ζ | ζ.im < W} ∧ ∀ ζ : ℂ, ζ.im < W → (∀ j ∈ J, ζ.im < (c j).im) →
      ∫ t in Ioc 0 r, V t * (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
        H ζ + ∑ j ∈ J, p j * ∫ t in Ioc 0 r, f j t *
          (exp (-(I * (ζ - c j) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := by
  have i1 := fun j => (halfPlane_of_rate (M := 0) (mf j) fun ε hε => by simpa using gf j ε hε).2
  have mR : AEStronglyMeasurable (fun t : ℝ => V t - ∑ j ∈ J, p j * (exp (I * c j * (t : ℂ)⁻¹) * f j t))
      (volume.restrict (Ioc 0 r)) := mV.sub (Finset.aestronglyMeasurable_fun_sum _ fun j _ =>
    ((Measurable.aestronglyMeasurable (by fun_prop)).mul (mf j)).const_mul _)
  obtain ⟨d0, i0⟩ := halfPlane_of_rate (M := W) mR jump
  refine ⟨fun ζ => ∫ t in Ioc 0 r, (V t - ∑ j ∈ J, p j * (exp (I * c j * (t : ℂ)⁻¹) * f j t)) *
    (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2), d0.comp (f := fun ζ : ℂ => I * ζ) (by fun_prop) fun ζ hζ => ?_,
    fun ζ hζ hc => ?_⟩
  · have : ζ.im < W := hζ
    simp only [mem_setOf_eq, mul_re, I_re, zero_mul, I_im, one_mul, zero_sub]; linarith
  · have key : ∀ j, ∀ t : ℝ, p j * (exp (I * c j * (t : ℂ)⁻¹) * f j t) * (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
        p j * (f j t * (exp (-(I * (ζ - c j) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) := by
      intro j t
      rw [show exp (-(I * (ζ - c j) * (t : ℂ)⁻¹)) = exp (I * c j * (t : ℂ)⁻¹) * exp (-(I * ζ * (t : ℂ)⁻¹)) by
        rw [← exp_add]; congr 1; ring]
      ring
    have j1 := fun j (hj : j ∈ J) => i1 j (I * (ζ - c j)) (by
      have := hc j hj
      simp only [mul_re, I_re, zero_mul, I_im, one_mul, zero_sub, sub_im, neg_zero]; linarith)
    have j0 := i0 (I * ζ) (by
      simp only [mul_re, I_re, zero_mul, I_im, one_mul, zero_sub]; linarith)
    simp only
    rw [← Finset.sum_congr rfl fun j _ => integral_const_mul (p j) _,
      ← integral_finset_sum _ fun j hj => (j1 j hj).const_mul (p j),
      ← integral_add j0 (integrable_finset_sum _ fun j hj => (j1 j hj).const_mul (p j))]
    refine integral_congr_ae (Eventually.of_forall fun t => ?_)
    simp only
    rw [sub_mul, Finset.sum_mul, Finset.sum_congr rfl fun j _ => key j t]; ring

end Complex.CauchyHeine
