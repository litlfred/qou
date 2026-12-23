import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.LinkingIntegral

/-!
# The linking integral on the 3-sphere and the stereographic projection

For two disjoint closed curves in `S³` and a point `p` off both, `coneK_eq_flat` compares the integral of the kernel `coneK` with Gauss's
integral of the stereographic images `flat p x`, the points of the hyperplane orthogonal to `p` with `x - p = (1 - ⟪p, x⟫) (flat p x - p)`.

The cone with vertex `0` over the first curve is moved to the cone with vertex `p`. A ray from `σ p` through `x` does not meet the second
curve, since it leaves the ball at `x`. The rays from `p` through `x` and through `flat p x` are the same. In the hyperplane picture
the rays are then turned into parallel lines, and the integral along the lines gives `1/r³` (`integral_flat`).

Archimedean step: T2 the linking integral on the 3-sphere and the stereographic projection

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-! ### The two deformations -/

/-- The coefficient `ρ`. -/
noncomputable def cA : Coef where
  f _ ρ := ρ
  f₁ _ _ := 0
  f₂ _ _ := 1
  f₁₂ _ _ := 0
  cf := by fun_prop
  cf₁ := by fun_prop
  cf₂ := by fun_prop
  cf₁₂ := by fun_prop
  d₁ _ _ := hasDerivAt_const _ _
  d₂ _ _ := hasDerivAt_id _
  d₁₂ _ _ := hasDerivAt_const _ _
  d₂₁ _ _ := hasDerivAt_const _ _

/-- The coefficient `1 - ρ`. -/
noncomputable def cB : Coef where
  f _ ρ := 1 - ρ
  f₁ _ _ := 0
  f₂ _ _ := -1
  f₁₂ _ _ := 0
  cf := by fun_prop
  cf₁ := by fun_prop
  cf₂ := by fun_prop
  cf₁₂ := by fun_prop
  d₁ _ _ := hasDerivAt_const _ _
  d₂ _ _ := (hasDerivAt_id _).const_sub 1
  d₁₂ _ _ := hasDerivAt_const _ _
  d₂₁ _ _ := hasDerivAt_const _ _

/-- The coefficient `σ (1 - 2ρ)`: the vertex is `σ p`. -/
noncomputable def cD : Coef where
  f σ ρ := σ * (1 - 2 * ρ)
  f₁ _ ρ := 1 - 2 * ρ
  f₂ σ _ := -2 * σ
  f₁₂ _ _ := -2
  cf := by fun_prop
  cf₁ := by fun_prop
  cf₂ := by fun_prop
  cf₁₂ := by fun_prop
  d₁ σ ρ := ((hasDerivAt_id σ).mul_const (1 - 2 * ρ)).congr_deriv (by ring)
  d₂ σ ρ := ((((hasDerivAt_id ρ).const_mul 2).const_sub 1).const_mul σ).congr_deriv (by ring)
  d₁₂ σ ρ := (((hasDerivAt_id ρ).const_mul 2).const_sub 1).congr_deriv (by ring)
  d₂₁ σ ρ := ((hasDerivAt_id σ).const_mul (-2)).congr_deriv (by ring)

/-- The coefficient from `ρ` to `2ρ(1-ρ)`. -/
noncomputable def cA' : Coef where
  f σ ρ := (1 - σ) * ρ + σ * (2 * ρ * (1 - ρ))
  f₁ _ ρ := -ρ + 2 * ρ * (1 - ρ)
  f₂ σ ρ := (1 - σ) + σ * (2 - 4 * ρ)
  f₁₂ _ ρ := 1 - 4 * ρ
  cf := by fun_prop
  cf₁ := by fun_prop
  cf₂ := by fun_prop
  cf₁₂ := by fun_prop
  d₁ σ ρ := ((((hasDerivAt_id σ).const_sub 1).mul_const ρ).add ((hasDerivAt_id σ).mul_const _)).congr_deriv (by ring)
  d₂ σ ρ := (((hasDerivAt_id ρ).const_mul (1 - σ)).add
    ((((hasDerivAt_id ρ).const_mul 2).mul ((hasDerivAt_id ρ).const_sub 1)).const_mul σ)).congr_deriv (by simp only [id]; ring)
  d₁₂ σ ρ := ((hasDerivAt_id ρ).neg.add
    (((hasDerivAt_id ρ).const_mul 2).mul ((hasDerivAt_id ρ).const_sub 1))).congr_deriv (by simp only [id]; ring)
  d₂₁ σ ρ := (((hasDerivAt_id σ).const_sub 1).add ((hasDerivAt_id σ).mul_const (2 - 4 * ρ))).congr_deriv (by ring)

/-- The coefficient from `1 - ρ` to `2ρ(1-ρ)`. -/
noncomputable def cB' : Coef where
  f σ ρ := (1 - σ) * (1 - ρ) + σ * (2 * ρ * (1 - ρ))
  f₁ _ ρ := -(1 - ρ) + 2 * ρ * (1 - ρ)
  f₂ σ ρ := -(1 - σ) + σ * (2 - 4 * ρ)
  f₁₂ _ ρ := 3 - 4 * ρ
  cf := by fun_prop
  cf₁ := by fun_prop
  cf₂ := by fun_prop
  cf₁₂ := by fun_prop
  d₁ σ ρ := ((((hasDerivAt_id σ).const_sub 1).mul_const (1 - ρ)).add ((hasDerivAt_id σ).mul_const _)).congr_deriv (by ring)
  d₂ σ ρ := ((((hasDerivAt_id ρ).const_sub 1).const_mul (1 - σ)).add
    ((((hasDerivAt_id ρ).const_mul 2).mul ((hasDerivAt_id ρ).const_sub 1)).const_mul σ)).congr_deriv (by simp only [id]; ring)
  d₁₂ σ ρ := (((hasDerivAt_id ρ).const_sub 1).neg.add
    (((hasDerivAt_id ρ).const_mul 2).mul ((hasDerivAt_id ρ).const_sub 1))).congr_deriv (by simp only [id]; ring)
  d₂₁ σ ρ := (((hasDerivAt_id σ).const_sub 1).neg.add ((hasDerivAt_id σ).mul_const (2 - 4 * ρ))).congr_deriv (by ring)

/-- The coefficient `1 - 2ρ`. -/
noncomputable def cD' : Coef where
  f _ ρ := 1 - 2 * ρ
  f₁ _ _ := 0
  f₂ _ _ := -2
  f₁₂ _ _ := 0
  cf := by fun_prop
  cf₁ := by fun_prop
  cf₂ := by fun_prop
  cf₁₂ := by fun_prop
  d₁ _ _ := hasDerivAt_const _ _
  d₂ _ ρ := (((hasDerivAt_id ρ).const_mul 2).const_sub 1).congr_deriv (by ring)
  d₁₂ _ _ := hasDerivAt_const _ _
  d₂₁ _ _ := hasDerivAt_const _ _

/-! ### The form at the ends -/

lemma ang_cone (ρ : ℝ) (A B u v : E4) : ang (ρ • A - (1 - ρ) • B) (A + B) (ρ • u) ((-(1 - ρ)) • v) =
    ρ * (1 - ρ) / dot4 (ρ • A - (1 - ρ) • B) (ρ • A - (1 - ρ) • B) ^ 2 * -det4 A B u v := by
  have e : det4 (ρ • A - (1 - ρ) • B) (A + B) (ρ • u) ((-(1 - ρ)) • v) = ρ * (1 - ρ) * -det4 A B u v := by
    simp only [det4, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]; ring
  rw [ang, e, mul_div_right_comm]

lemma det4_scale (l m l' m' : ℝ) (A B A' B' : E4) :
    det4 (l • A) (m • B) (l • A' + l' • A) (m • B' + m' • B) = l ^ 2 * m ^ 2 * det4 A B A' B' := by
  simp only [det4, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]; ring

lemma ang_flat {ρ : ℝ} {W p : E4} (u v : E4) (hp : dot4 p p = 1) (hW : dot4 W p = 0) :
    ang ((2 * ρ * (1 - ρ)) • W + (1 - 2 * ρ) • p) ((2 - 4 * ρ) • W + (-2 : ℝ) • p) ((2 * ρ * (1 - ρ)) • u) ((-(2 * ρ * (1 - ρ))) • v) =
      (2 * ρ * (1 - ρ)) ^ 2 * (1 + (2 * ρ - 1) ^ 2) / ((2 * ρ * (1 - ρ)) ^ 2 * dot4 W W + (2 * ρ - 1) ^ 2) ^ 2 * det4 W p u v := by
  have e : det4 ((2 * ρ * (1 - ρ)) • W + (1 - 2 * ρ) • p) ((2 - 4 * ρ) • W + (-2 : ℝ) • p) ((2 * ρ * (1 - ρ)) • u)
      ((-(2 * ρ * (1 - ρ))) • v) = (2 * ρ * (1 - ρ)) ^ 2 * (1 + (2 * ρ - 1) ^ 2) * det4 W p u v := by
    simp only [det4, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]; ring
  have e2 : dot4 ((2 * ρ * (1 - ρ)) • W + (1 - 2 * ρ) • p) ((2 * ρ * (1 - ρ)) • W + (1 - 2 * ρ) • p) =
      (2 * ρ * (1 - ρ)) ^ 2 * dot4 W W + (2 * ρ - 1) ^ 2 := by
    have : dot4 ((2 * ρ * (1 - ρ)) • W + (1 - 2 * ρ) • p) ((2 * ρ * (1 - ρ)) • W + (1 - 2 * ρ) • p) =
        (2 * ρ * (1 - ρ)) ^ 2 * dot4 W W + 2 * (2 * ρ * (1 - ρ)) * (1 - 2 * ρ) * dot4 W p + (1 - 2 * ρ) ^ 2 * dot4 p p := by
      simp only [dot4, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]; ring
    rw [this, hp, hW]; ring
  rw [ang, e, e2, mul_div_right_comm]

/-! ### The rays do not meet the second curve -/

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
