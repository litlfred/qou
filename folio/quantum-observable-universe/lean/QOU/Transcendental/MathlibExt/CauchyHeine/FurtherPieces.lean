import QOU.Transcendental.MathlibExt.CauchyHeine.HalfPlaneOfRate
import QOU.Transcendental.MathlibExt.CauchyHeine.TemperedRay

/-!
# The near part of the upper imaginary axis, term by term

One step of the chain in `FurtherSingularities.lean`.

Insert the expansion of the jump. The term `e^{−(n+1)ω/t}` shifts the parameter by `(n+1)ωi`, and the oscillating
factor `e^{ia/t}` shifts it by `a`. The remainder is holomorphic below height `(N+1)ω`.

Archimedean step: T3 further_pieces
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The Laplace integral of a jump that is a series in `e^{−ω/t}`.** -/
theorem further_pieces {r a ω C : ℝ} {K : ℕ} {L : ℂ → ℂ} {V : ℝ → ℂ} {p s : ℕ → ℂ} (hω : 0 < ω)
    (dL : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → DifferentiableAt ℂ L τ)
    (hC : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → ‖τ ^ K * L τ‖ ≤ C)
    (mV : AEStronglyMeasurable V (volume.restrict (Ioc 0 r))) (N : ℕ)
    (jump : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖V t - ∑ n ∈ Finset.range N,
      exp (-(((n + 1) * ω : ℝ) * (t : ℂ)⁻¹)) * (p n * L (t * I) + s n * exp (I * a * (t : ℂ)⁻¹) * L (t * -I))‖ ≤
        C * Real.exp ((ε - (N + 1) * ω) / t)) :
    ∃ H : ℂ → ℂ, DifferentiableOn ℂ H {ζ | ζ.im < (N + 1) * ω} ∧ ∀ ζ : ℂ, ζ.im < ω →
      ∫ t in Ioc 0 r, V t * (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
        H ζ + ∑ n ∈ Finset.range N,
          (p n * (∫ t in Ioc 0 r, L (t * I) *
              (exp (-(I * (ζ - ((n + 1) * ω : ℝ) * I) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) +
            s n * ∫ t in Ioc 0 r, L (t * -I) *
              (exp (-(I * (ζ - a - ((n + 1) * ω : ℝ) * I) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) := by
  obtain ⟨m1, g1⟩ := tempered_ray (u := I) (by simp) (by simp) dL hC
  obtain ⟨m2, g2⟩ := tempered_ray (u := -I) (by simp) (by simp) dL hC
  have i1 := (halfPlane_of_rate (M := 0) m1 fun ε hε => by simpa using g1 ε hε).2
  have i2 := (halfPlane_of_rate (M := 0) m2 fun ε hε => by simpa using g2 ε hε).2
  obtain ⟨T, hT⟩ : ∃ T : ℕ → ℝ → ℂ, ∀ n t, T n t = exp (-(((n + 1) * ω : ℝ) * (t : ℂ)⁻¹)) *
      (p n * L (t * I) + s n * exp (I * a * (t : ℂ)⁻¹) * L (t * -I)) := ⟨_, fun _ _ => rfl⟩
  have mT : ∀ n, AEStronglyMeasurable (T n) (volume.restrict (Ioc 0 r)) := fun n => by
    rw [funext (hT n)]
    exact (Measurable.aestronglyMeasurable (by fun_prop)).mul ((m1.const_mul _).add
      ((Measurable.aestronglyMeasurable (by fun_prop)).mul m2))
  have mR : AEStronglyMeasurable (fun t : ℝ => V t - ∑ n ∈ Finset.range N, T n t) (volume.restrict (Ioc 0 r)) :=
    mV.sub (Finset.aestronglyMeasurable_fun_sum _ fun n _ => mT n)
  obtain ⟨d0, i0⟩ := halfPlane_of_rate (M := (N + 1) * ω) mR (by simpa only [hT] using jump)
  refine ⟨fun ζ => ∫ t in Ioc 0 r, (V t - ∑ n ∈ Finset.range N, T n t) *
    (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2), d0.comp (f := fun ζ : ℂ => I * ζ) (by fun_prop) fun ζ hζ => ?_,
    fun ζ hζ => ?_⟩
  · have : ζ.im < (N + 1) * ω := hζ
    simp only [mem_setOf_eq, mul_re, I_re, zero_mul, I_im, one_mul, zero_sub]; linarith
  · have key : ∀ n : ℕ, ∀ t : ℝ, T n t * (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
        p n * (L (t * I) * (exp (-(I * (ζ - ((n + 1) * ω : ℝ) * I) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) +
          s n * (L (t * -I) * (exp (-(I * (ζ - a - ((n + 1) * ω : ℝ) * I) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) := by
      intro n t
      have e1 : exp (-(I * (ζ - ((n + 1) * ω : ℝ) * I) * (t : ℂ)⁻¹)) =
          exp (-(((n + 1) * ω : ℝ) * (t : ℂ)⁻¹)) * exp (-(I * ζ * (t : ℂ)⁻¹)) := by
        rw [← exp_add]; congr 1; linear_combination ((n + 1) * ω : ℝ) * (t : ℂ)⁻¹ * I_sq
      have e2 : exp (-(I * (ζ - a - ((n + 1) * ω : ℝ) * I) * (t : ℂ)⁻¹)) =
          exp (-(((n + 1) * ω : ℝ) * (t : ℂ)⁻¹)) * exp (I * a * (t : ℂ)⁻¹) * exp (-(I * ζ * (t : ℂ)⁻¹)) := by
        rw [← exp_add, ← exp_add]; congr 1; linear_combination ((n + 1) * ω : ℝ) * (t : ℂ)⁻¹ * I_sq
      rw [e1, e2, hT]; ring
    have re : ∀ n : ℕ, ζ.im < (n + 1) * ω := fun n => hζ.trans_le (by nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
    have j1 := fun n : ℕ => i1 (I * (ζ - ((n + 1) * ω : ℝ) * I)) (by
      have := re n
      simp only [mul_re, I_re, zero_mul, I_im, one_mul, zero_sub, sub_im, im_ofReal_mul, mul_one, neg_zero]
      linarith)
    have j2 := fun n : ℕ => i2 (I * (ζ - a - ((n + 1) * ω : ℝ) * I)) (by
      have := re n
      simp only [mul_re, I_re, zero_mul, I_im, one_mul, zero_sub, sub_im, im_ofReal_mul, mul_one, neg_zero, ofReal_im]
      linarith)
    have j0 := i0 (I * ζ) (by
      have := re N
      simp only [mul_re, I_re, zero_mul, I_im, one_mul, zero_sub]; linarith)
    have jT : ∀ n : ℕ, IntegrableOn (fun t : ℝ => T n t * (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) (Ioc 0 r) :=
      fun n => by
        rw [funext (key n)]
        exact ((j1 n).const_mul _).add ((j2 n).const_mul _)
    have sT : ∀ n : ℕ, ∫ t in Ioc 0 r, T n t * (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
        p n * (∫ t in Ioc 0 r, L (t * I) *
            (exp (-(I * (ζ - ((n + 1) * ω : ℝ) * I) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) +
          s n * ∫ t in Ioc 0 r, L (t * -I) *
            (exp (-(I * (ζ - a - ((n + 1) * ω : ℝ) * I) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := fun n => by
      rw [funext (key n), integral_add ((j1 n).const_mul (p n)) ((j2 n).const_mul (s n)), integral_const_mul,
        integral_const_mul]
    simp only
    rw [← Finset.sum_congr rfl fun n _ => sT n, ← integral_finset_sum _ fun n _ => jT n,
      ← integral_add j0 (integrable_finset_sum _ fun n _ => jT n)]
    refine integral_congr_ae (Eventually.of_forall fun t => ?_)
    simp only
    rw [sub_mul, Finset.sum_mul]; ring

end Complex.CauchyHeine
