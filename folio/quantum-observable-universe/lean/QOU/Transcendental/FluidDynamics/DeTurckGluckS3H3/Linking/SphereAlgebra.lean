import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`

Pointwise identities for `y ≠ ±x`: the integrand with parallel transport is `-2 coneK x y · det(x, y, x', y')`
(`parIntegrand_eq`), and the integrand with left translation minus `L(x') ⬝ y'` differs from it by the mixed second derivative of
`(π - α)²/2`, `α` the distance (`leftIntegrand_eq`).

Archimedean step: T3 the integrands of the linking integrals on the 3-sphere

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- The denominator `|ρ x - (1-ρ) y|²` for unit vectors with inner product `c`. -/
def quad (c ρ : ℝ) : ℝ := ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c

/-- The integral of `1 / |ρ x - (1-ρ) y|²`. -/
noncomputable def quadInt (c : ℝ) : ℝ := ∫ ρ in (0 : ℝ)..1, (quad c ρ)⁻¹

/-- The integral of `ρ(1-ρ) / |ρ x - (1-ρ) y|⁴`. -/
noncomputable def quadInt₂ (c : ℝ) : ℝ := ∫ ρ in (0 : ℝ)..1, ρ * (1 - ρ) / quad c ρ ^ 2

lemma coneK_eq (x y : S3) : coneK x.v y.v = quadInt₂ (dot4 x.v y.v) := by
  refine intervalIntegral.integral_congr fun ρ _ => ?_
  have e : dot4 (ρ • x.v - (1 - ρ) • y.v) (ρ • x.v - (1 - ρ) • y.v) =
      ρ ^ 2 * dot4 x.v x.v + (1 - ρ) ^ 2 * dot4 y.v y.v - 2 * ρ * (1 - ρ) * dot4 x.v y.v := by
    simp only [dot4, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]; ring
  simp only [quad]
  rw [e, dot4_v, dot4_v, mul_one, mul_one]

/-- The triple product of imaginary parts. -/
lemma triple_comp (y a b d : E4) : triple (comp y a) (comp y b) (comp y d) = dot4 y y * -det4 d y a b := by
  simp [triple, comp, det4, dot4]; ring

lemma triple_sub_smul (u v w : T3) (k : ℝ) : triple (u - k • w) v (-w) = -triple u v w := by
  simp [triple]; ring

lemma triple_smul (k : ℝ) (u v w : T3) : triple u v (k • w) = k * triple u v w := by simp [triple]; ring

lemma triple_neg (u v w : T3) : triple u v (-w) = -triple u v w := by simp [triple]; ring

/-- The inner product of two velocities. -/
lemma dot4_frame (x y : E4) (u v : T3) :
    dot4 (frame x u) (frame y v) = dot4 x y * inner ℝ u v + triple u v (comp y x) := by
  rw [inner3]; simp [dot4, frame, triple, comp]; ring

/-- The determinant of two points and two velocities. -/
lemma det4_frame₂ (x y : E4) (u v : T3) :
    det4 x y (frame x u) (frame y v) = -(dot4 x y * triple u v (comp y x)) + dot4 (frame x u) y * dot4 x (frame y v) +
      (dot4 x x * dot4 y y - dot4 x y ^ 2) * inner ℝ u v := by
  rw [inner3]; simp [det4, dot4, frame, triple, comp]; ring

lemma hasDerivAt_cot_inv {α : ℝ} (h : sin α ≠ 0) :
    HasDerivAt (fun α => (π - α) * cot α) (-(cos α / sin α) - (π - α) / sin α ^ 2) α := by
  have e : (fun α => (π - α) * cot α) = fun α => (π - α) * (cos α / sin α) := funext fun α => by rw [cot_eq_cos_div_sin]
  rw [e]
  refine (((hasDerivAt_id α).const_sub π).mul ((hasDerivAt_cos α).div (hasDerivAt_sin α) h)).congr_deriv ?_
  have := cos_sq_add_sin_sq α
  simp only [id, Pi.div_apply]
  field_simp
  linear_combination (α - π) * this

lemma hasDerivAt_inv_sin {α : ℝ} (h : sin α ≠ 0) :
    HasDerivAt (fun α => (π - α) * (sin α)⁻¹) (-(sin α)⁻¹ - (π - α) * cos α / sin α ^ 2) α := by
  refine (((hasDerivAt_id α).const_sub π).mul ((hasDerivAt_sin α).inv h)).congr_deriv ?_
  simp only [id, Pi.inv_apply]
  ring

section Generic

variable {x y : S3} (h : x ≠ y) (h' : y.v ≠ -x.v)

include h h'

lemma dist_pos_lt : 0 < dist x y ∧ dist x y < π := by
  refine ⟨dist_pos.2 h, lt_of_le_of_ne (dist_le_pi x y) fun h1 => h' ?_⟩
  rw [← inner_eq_neg_one_iff, ← cos_dist, h1, cos_pi]

lemma quadInt_eq : quadInt (dot4 x.v y.v) = (π - dist x y) * (sin (dist x y))⁻¹ := by
  obtain ⟨h1, h2⟩ := dist_pos_lt h h'
  rw [← integral_quad h1 h2, cos_dist, ← dot4_eq]; rfl

lemma quadInt₂_eq : quadInt₂ (dot4 x.v y.v) = (sin (dist x y) + (π - dist x y) * cos (dist x y)) / (2 * sin (dist x y) ^ 3) := by
  obtain ⟨h1, h2⟩ := dist_pos_lt h h'
  rw [← integral_quad_sq h1 h2, cos_dist, ← dot4_eq]; rfl

omit h in
lemma gradDist_eq : gradDist x y = (sin (dist x y))⁻¹ • -comp y.v x.v := by
  rw [gradDist, if_neg fun e => h' ((inner_eq_neg_one_iff _ _).1 e), map_neg]

/-- The integrand with parallel transport. -/
lemma parIntegrand_eq (u v : T3) :
    triple (transport y x u) v (deriv (fun α => (π - α) * (sin α)⁻¹) (dist x y) • gradDist x y) =
      2 * (quadInt₂ (dot4 x.v y.v) * -det4 x.v y.v (frame x.v u) (frame y.v v)) := by
  have hs := sin_dist_pos h h'
  have e : triple (transport y x u) v (-comp y.v x.v) = det4 x.v y.v (frame x.v u) (frame y.v v) := by
    rw [transport_apply h', ambient_apply, map_sub, map_smul, map_add, comp_self, add_zero, triple_sub_smul]
    conv_lhs => rw [← comp_frame y.norm_v v]
    rw [triple_comp, dot4_v]; ring
  rw [gradDist_eq h', (hasDerivAt_inv_sin hs.ne').deriv, triple_smul, triple_smul, e, quadInt₂_eq h h']
  field_simp
  ring

/-- The integrand with left translation. -/
lemma leftIntegrand_eq (u v : T3) :
    triple u v (deriv (fun α => (π - α) * cot α) (dist x y) • gradDist x y) =
      inner ℝ u v + 2 * (quadInt₂ (dot4 x.v y.v) * -det4 x.v y.v (frame x.v u) (frame y.v v)) +
        (2 * quadInt₂ (dot4 x.v y.v) * (dot4 (frame x.v u) y.v * dot4 x.v (frame y.v v)) +
          quadInt (dot4 x.v y.v) * dot4 (frame x.v u) (frame y.v v)) := by
  have hs := (sin_dist_pos h h').ne'
  have hc : dot4 x.v y.v = cos (dist x y) := by rw [cos_dist, dot4_eq]
  have hcs := cos_sq_add_sin_sq (dist x y)
  rw [gradDist_eq h', (hasDerivAt_cot_inv hs).deriv, triple_smul, triple_smul, triple_neg, det4_frame₂, dot4_frame, dot4_v, dot4_v,
    quadInt₂_eq h h', quadInt_eq h h', hc]
  have e : cos (dist x y) ^ 2 = 1 - sin (dist x y) ^ 2 := by linarith
  generalize triple u v (comp y.v x.v) = τ
  generalize (inner ℝ u v : ℝ) = i
  generalize dot4 (frame x.v u) y.v * dot4 x.v (frame y.v v) = j
  field_simp
  ring_nf
  simp only [show cos (dist x y) ^ 3 = cos (dist x y) * (1 - sin (dist x y) ^ 2) by rw [← e]; ring, e]
  ring

end Generic

end QOU.FluidDynamics.S3
