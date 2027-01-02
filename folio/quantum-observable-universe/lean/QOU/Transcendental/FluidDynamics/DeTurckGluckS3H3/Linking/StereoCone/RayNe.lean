import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone.Defs

/-!
# The linking integral on the 3-sphere and the stereographic projection: `ray_ne`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone`.

Archimedean step: T2 `ray_ne`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- A ray from `σ p`, `0 ≤ σ ≤ 1`, through a point `x` of the sphere does not meet the sphere in another point, if `x ≠ p`. -/
lemma ray_ne {x y p : E4} (hx : dot4 x x = 1) (hy : dot4 y y = 1) (hp : dot4 p p = 1) (hxy : x ≠ y) (hxp : x ≠ p) (hyp : y ≠ p)
    {σ ρ : ℝ} (hσ : σ ∈ Icc (0 : ℝ) 1) (hρ : ρ ∈ Icc (0 : ℝ) 1) : ρ • (x - σ • p) - (1 - ρ) • (y - σ • p) ≠ 0 := by
  -- a point of the sphere is not `σ p`
  have key : ∀ z : E4, dot4 z z = 1 → z ≠ p → z - σ • p ≠ 0 := fun z hz hzp h => by
    have h1 : z = σ • p := sub_eq_zero.1 h
    rw [h1, dot4_smul, hp, mul_one] at hz
    have h2 : σ = 1 := by nlinarith [hσ.1]
    rw [h2, one_smul] at h1; exact hzp h1
  intro h
  have hA := key x hx hxp
  have hB := key y hy hyp
  have hA' : 0 < dot4 (x - σ • p) (x - σ • p) := by rw [dot4_eq]; exact real_inner_self_pos.2 hA
  have h1 : ρ • (x - σ • p) = (1 - ρ) • (y - σ • p) := sub_eq_zero.1 h
  have hρ1 : 0 < 1 - ρ := by
    rcases (sub_nonneg.2 hρ.2).eq_or_lt with e | e
    · have e' : ρ = 1 := by linarith
      rw [← e, e', one_smul, zero_smul] at h1; exact absurd h1 hA
    · exact e
  set r := ρ / (1 - ρ) with hr
  have hr0 : 0 ≤ r := div_nonneg hρ.1 hρ1.le
  have h2 : y - σ • p = r • (x - σ • p) := by
    rw [hr, div_eq_inv_mul, mul_smul, h1, smul_smul, inv_mul_cancel₀ hρ1.ne', one_smul]
  have h3 : y = σ • p + r • (x - σ • p) := by rw [← h2]; abel
  have e1 : dot4 y y = σ ^ 2 * dot4 p p + 2 * σ * r * dot4 (x - σ • p) p + r ^ 2 * dot4 (x - σ • p) (x - σ • p) := by
    rw [h3]; simp only [dot4, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]; ring
  have e2 : dot4 x x = σ ^ 2 * dot4 p p + 2 * σ * dot4 (x - σ • p) p + dot4 (x - σ • p) (x - σ • p) := by
    simp only [dot4, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]; ring
  rw [hy, hp] at e1
  rw [hx, hp] at e2
  have h4 : (r - 1) * (r * dot4 (x - σ • p) (x - σ • p) + (1 - σ ^ 2)) = 0 := by linear_combination r * e2 - e1
  have h5 : 0 ≤ 1 - σ ^ 2 := by nlinarith [hσ.1, hσ.2]
  rcases mul_eq_zero.1 h4 with h6 | h6
  · have : r = 1 := by linarith
    rw [this, one_smul, add_sub_cancel] at h3
    exact hxy h3.symm
  · have h7 : r * dot4 (x - σ • p) (x - σ • p) = 0 := le_antisymm (by linarith) (mul_nonneg hr0 hA'.le)
    rcases mul_eq_zero.1 h7 with h8 | h8
    · rw [h8, zero_smul] at h2; exact hB h2
    · exact hA'.ne' h8

end QOU.FluidDynamics.S3
