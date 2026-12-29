import QOU.Transcendental.MathlibExt.MedianSum.BorelRay.RayEqMoment

/-!
# The ray integral is a Borel–Laplace sum: `ray_eq_poly_add`

A step of `BorelRay`.

Archimedean step: T2 ray_eq_poly_add
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The ray integral is a polynomial in `w` plus the integral against the remainder. -/
theorem ray_eq_poly_add {G : ℂ → ℂ} (hG : RayDecay G) (p : ℝ) (ℓ : ℕ) {β : ℝ} (h1 : 0 < β)
    (h2 : β < Real.pi) {w : ℂ} (hw : -(w * exp (-(β * I))) ∈ slitPlane) :
    (Integrable fun x : ℝ => G (exp (x + β * I)) * exp (((p + 1 : ℝ) : ℂ) * (x + β * I)) *
      rem p ℓ (w * exp (-(x + β * I)))) ∧
    ray G (p + 1) p β w = (∑ n ∈ Finset.range ℓ, bc p n * moment G p n * w ^ n) +
      ∫ x : ℝ, G (exp (x + β * I)) * exp (((p + 1 : ℝ) : ℂ) * (x + β * I)) *
        rem p ℓ (w * exp (-(x + β * I))) := by
  have hs := Real.sin_pos_of_pos_of_lt_pi h1 h2
  have i1 := integrable_intg hG (p + 1) p hs hw
  have i2 : ∀ n : ℕ, Integrable fun x : ℝ => bc p n * w ^ n * intg G (p + 1 - n) 0 0 (x + β * I) :=
      by
    intro n
    refine Integrable.const_mul ?_ _
    obtain ⟨φ, h3, h4⟩ := exists_between h2
    have h5 := integrable_intg hG (p + 1 - n) 0 hs (w := I * exp (β * I)) (by
      rw [mul_assoc, ← exp_add, add_neg_cancel, exp_zero, mul_one]; right; simp)
    simpa [intg] using h5
  have e1 : ∀ x : ℝ, G (exp (x + β * I)) * exp (((p + 1 : ℝ) : ℂ) * (x + β * I)) *
      rem p ℓ (w * exp (-(x + β * I))) = intg G (p + 1) p w (x + β * I) -
        ∑ n ∈ Finset.range ℓ, bc p n * w ^ n * intg G (p + 1 - n) 0 0 (x + β * I) := fun x => by
    rw [rem, mul_sub, intg, Finset.mul_sum]
    congr 1
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [intg, mul_pow, ← exp_nat_mul]
    have : exp (((p + 1 - n : ℝ) : ℂ) * (x + β * I)) =
        exp (((p + 1 : ℝ) : ℂ) * (x + β * I)) * exp (n * -(x + β * I)) := by
      rw [← exp_add]; congr 1; push_cast; ring
    rw [this]; simp; ring
  have i3 := i1.sub (integrable_finset_sum (Finset.range ℓ) fun n _ => i2 n)
  refine ⟨i3.congr (.of_forall fun x => (e1 x).symm), ?_⟩
  simp_rw [e1]
  rw [integral_sub i1 (integrable_finset_sum _ fun n _ => i2 n), integral_finset_sum _
    fun n _ => i2 n, ← ray]
  have e2 : ∀ n : ℕ, ∫ x : ℝ, bc p n * w ^ n * intg G (p + 1 - n) 0 0 (x + β * I) =
      bc p n * moment G p n * w ^ n := fun n => by
    rw [integral_const_mul, ← ray, ray_eq_moment hG p n h1 h2]; ring
  simp_rw [e2]
  ring

end MathlibExt.MedianSum
