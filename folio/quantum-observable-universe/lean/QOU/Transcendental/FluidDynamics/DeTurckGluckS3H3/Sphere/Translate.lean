import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart

/-!
# The kernels of the Biot–Savart integrals as functions on the group

Transport from `y z` to `y`, the gradient of the distance and the three kernels, in terms of `z`.

Archimedean step: T2 the kernels on the group of unit quaternions

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma inner_mul (y z : S3) : inner ℝ (y * z).v y.v = re z := by
  have e := sum_sq y.norm_v
  rw [PiLp.inner_apply, Fin.sum_univ_four]
  simp [mul_v, qm, re]
  linear_combination z.v 0 * e

lemma dist_mul (y z : S3) : dist (y * z) y = dist z 1 := by
  rw [dist_eq_arccos_re z, dist_eq_arccos_inner, inner_mul] where
  dist_eq_arccos_inner (x y : S3) : dist x y = arccos (inner ℝ x.v y.v) := by
    rw [← cos_dist, arccos_cos dist_nonneg (dist_le_pi x y)]
  dist_eq_arccos_re (z : S3) : dist z 1 = arccos (re z) := by
    rw [re_eq_cos, arccos_cos dist_nonneg (dist_le_pi z 1)]

lemma comp_mul (y z : S3) : comp y.v (y * z).v = im z := by
  have e := sum_sq y.norm_v
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [mul_v, qm, comp, im]
  · linear_combination z.v 1 * e
  · linear_combination z.v 2 * e
  · linear_combination z.v 3 * e

lemma comp_frame_mul (y z : S3) (v : T3) : comp y.v (frame (y * z).v v) = re z • v + cross (im z) v := by
  have e := sum_sq y.norm_v
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [mul_v, qm, comp, im, re, frame, cross_eq]
  · linear_combination (z.v 0 * v 0 + z.v 2 * v 2 - z.v 3 * v 1) * e
  · linear_combination (z.v 0 * v 1 + z.v 3 * v 0 - z.v 1 * v 2) * e
  · linear_combination (z.v 0 * v 2 + z.v 1 * v 1 - z.v 2 * v 0) * e

lemma inner_frame_mul (y z : S3) (v : T3) : inner ℝ y.v (frame (y * z).v v) = -inner ℝ (im z) v := by
  have e := sum_sq y.norm_v
  rw [PiLp.inner_apply, Fin.sum_univ_four, inner3]
  simp [mul_v, qm, im, frame]
  linear_combination -(z.v 1 * v 0 + z.v 2 * v 1 + z.v 3 * v 2) * e

lemma re_ne {z : S3} (h : z ≠ opp) : re z ≠ -1 := fun e => h (S3.ext (by
  refine (inner_eq_neg_one_iff 1 z).1 ?_
  rw [real_inner_comm]; have := inner_mul 1 z; rw [one_mul] at this; rw [this, e]))

lemma transport_mul (y : S3) {z : S3} (h : z ≠ opp) (v : T3) :
    S3.transport y (y * z) v = re z • v + cross (im z) v + (inner ℝ (im z) v / (1 + re z)) • im z := by
  have h1 : y.v ≠ -(y * z).v := fun e => re_ne h (by rw [← inner_mul y z]; exact (inner_eq_neg_one_iff _ _).2 e)
  rw [transport_apply h1, ambient_apply, map_sub, map_smul, map_add, comp_mul, comp_self, add_zero, comp_frame_mul, inner_frame_mul,
    inner_mul, neg_div, neg_smul, sub_neg_eq_add]

lemma gradDist_mul (y : S3) {z : S3} (h : z ≠ opp) : gradDist (y * z) y = -((sin (dist z 1))⁻¹ • im z) := by
  rw [gradDist, if_neg (by rw [inner_mul]; exact re_ne h), dist_mul, map_neg, comp_mul, smul_neg]

variable {z : S3}

/-- The derivative of a function of the distance, times the gradient of the distance. -/
lemma smul_gradDist (y : S3) (h : z ≠ opp) {d q : ℝ} (hd : d = q * sin (dist z 1)) (h1 : z ≠ 1) :
    d • gradDist (y * z) y = -(q • im z) := by
  have hs := (sin_pos_of_pos_of_lt_pi (dist_pos.2 h1) (dist_lt_pi h)).ne'
  rw [gradDist_mul y h, hd, smul_neg, smul_smul, mul_assoc, mul_inv_cancel₀ hs, mul_one]

/-- `Q = (s c + π - α)/s³`. -/
lemma kQ_cos {α : ℝ} (h0 : 0 < α) (h1 : α < π) : kQ (cos α) = (sin α * cos α + (π - α)) / sin α ^ 3 := by
  have hs := (sin_pos_of_pos_of_lt_pi h0 h1).ne'
  have e := sin_sq_add_cos_sq α
  rw [kQ, kP_cos h0 h1, kJ_cos h0 h1]
  field_simp
  linear_combination (π - α) * e

lemma deriv_kernel {α : ℝ} (h0 : 0 < α) (h1 : α < π) :
    deriv (DeTurckGluck.kernel .sphere) α = 1 / (4 * π ^ 2) * kP (cos α) * sin α := by
  have hs := (sin_pos_of_pos_of_lt_pi h0 h1).ne'
  have h : HasDerivAt (fun α => -(1 / (4 * π ^ 2)) * (π - α) / sin α) _ α :=
    ((((hasDerivAt_id α).const_sub π).const_mul (-(1 / (4 * π ^ 2)))).div (hasDerivAt_sin α) hs)
  change deriv (fun α => -(1 / (4 * π ^ 2)) * (π - α) / sin α) α = _
  rw [h.deriv, kP_cos h0 h1]
  field_simp
  simp; ring

lemma deriv_phi0 {α : ℝ} (h0 : 0 < α) (h1 : α < π) :
    deriv (fun α => -(1 / (4 * π ^ 2)) * (π - α) * cot α) α = 1 / (4 * π ^ 2) * kQ (cos α) * sin α := by
  have hs := (sin_pos_of_pos_of_lt_pi h0 h1).ne'
  have e := sin_sq_add_cos_sq α
  have h : HasDerivAt (fun α => -(1 / (4 * π ^ 2)) * (π - α) * (cos α / sin α)) _ α :=
    ((((hasDerivAt_id α).const_sub π).const_mul (-(1 / (4 * π ^ 2)))).mul ((hasDerivAt_cos α).div (hasDerivAt_sin α) hs))
  simp only [cot_eq_cos_div_sin]
  rw [h.deriv, kQ_cos h0 h1]
  field_simp
  simp
  linear_combination (π - α) * e

lemma deriv_phi1 {α : ℝ} (h0 : 0 < α) (h1 : α < π) :
    deriv (fun α => -(1 / (16 * π ^ 2)) * α * (2 * π - α)) α = -(1 / (8 * π ^ 2) * kJ (cos α) * sin α) := by
  have hs := (sin_pos_of_pos_of_lt_pi h0 h1).ne'
  have h : HasDerivAt (fun α => -(1 / (16 * π ^ 2)) * α * (2 * π - α)) _ α :=
    (((hasDerivAt_id α).const_mul (-(1 / (16 * π ^ 2)))).mul ((hasDerivAt_id α).const_sub (2 * π)))
  rw [h.deriv, kJ_cos h0 h1]
  field_simp
  simp; ring

/-- **The kernel of the Biot–Savart integral.** -/
lemma kernel_eq (y : S3) (h1 : z ≠ 1) (h : z ≠ opp) (v : T3) :
    cross (S3.transport y (y * z) v) (deriv (DeTurckGluck.kernel .sphere) (dist (y * z) y) • gradDist (y * z) y) =
      (1 / (4 * π ^ 2)) • ker 1 z v := by
  have a0 := dist_pos.2 h1
  have a1 := dist_lt_pi h
  rw [transport_mul y h, dist_mul, smul_gradDist y h (q := 1 / (4 * π ^ 2) * kP (re z)) (by rw [deriv_kernel a0 a1, re_eq_cos]) h1, ker]
  refine PiLp.ext fun i => ?_
  simp only [PiLp.add_apply, PiLp.neg_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  generalize inner ℝ (im z) v / (1 + re z) = t
  ring

end QOU.FluidDynamics.S3
