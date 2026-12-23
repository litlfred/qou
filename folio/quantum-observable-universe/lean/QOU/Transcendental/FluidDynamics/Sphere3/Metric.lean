import Mathlib.Geometry.Euclidean.Angle.Unoriented.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# The unit 3-sphere with its geodesic distance

`S3` is the unit sphere of `ℝ⁴`. The distance of two points is the angle between them (`dist_eq`), at
most `π` (`dist_le_pi`). The topology is that of `ℝ⁴` (`isEmbedding_coords`).

Used for the spherical clause of DeTurck and Gluck, Theorem 7
(`QOU/Transcendental/FluidDynamics/DeTurckGluckS3H3`).

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

/-- `ℝ⁴`. -/
abbrev E4 := EuclideanSpace ℝ (Fin 4)

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The unit 3-sphere. -/
@[ext]
structure S3 where
  v : E4
  norm_v : ‖v‖ = 1

namespace S3

/-- The triangle inequality for angles of unit vectors. -/
lemma angle_triangle {x y z : E4} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) (hz : ‖z‖ = 1) :
    angle x z ≤ angle x y + angle y z := by
  by_cases h : π ≤ angle x y + angle y z
  · exact (angle_le_pi _ _).trans h
  push_neg at h
  have a0 := angle_nonneg x y
  have b0 := angle_nonneg y z
  rw [← strictAntiOn_cos.le_iff_ge ⟨by linarith, h.le⟩ ⟨angle_nonneg _ _, angle_le_pi _ _⟩, cos_add]
  have c1 : cos (angle x y) = ⟪x, y⟫ := by rw [cos_angle, hx, hy]; simp
  have c2 : cos (angle y z) = ⟪y, z⟫ := by rw [cos_angle, hy, hz]; simp
  have c3 : cos (angle x z) = ⟪x, z⟫ := by rw [cos_angle, hx, hz]; simp
  have hyy : ⟪y, y⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hy, one_pow]
  have n1 : ‖x - ⟪x, y⟫ • y‖ = sin (angle x y) := by
    refine (pow_left_inj₀ (norm_nonneg _) (sin_angle_nonneg _ _) two_ne_zero).1 ?_
    rw [sin_sq, c1, @norm_sub_sq_real, norm_smul, hx, hy, inner_smul_right, Real.norm_eq_abs, mul_one,
      sq_abs]; ring
  have n2 : ‖z - ⟪y, z⟫ • y‖ = sin (angle y z) := by
    refine (pow_left_inj₀ (norm_nonneg _) (sin_angle_nonneg _ _) two_ne_zero).1 ?_
    rw [sin_sq, c2, @norm_sub_sq_real, norm_smul, hz, hy, inner_smul_right, Real.norm_eq_abs, mul_one,
      sq_abs, real_inner_comm]; ring
  have h1 := neg_le_of_abs_le (abs_real_inner_le_norm (x - ⟪x, y⟫ • y) (z - ⟪y, z⟫ • y))
  rw [n1, n2] at h1
  have h2 : ⟪x - ⟪x, y⟫ • y, z - ⟪y, z⟫ • y⟫ = ⟪x, z⟫ - ⟪x, y⟫ * ⟪y, z⟫ := by
    simp only [inner_sub_left, inner_sub_right, inner_smul_right, real_inner_smul_left, hyy]; ring
  rw [h2] at h1
  rw [c1, c2, c3]; linarith

noncomputable instance : Dist S3 := ⟨fun p q => angle p.v q.v⟩

/-- **The distance** is the angle. -/
theorem dist_eq (p q : S3) : dist p q = angle p.v q.v := rfl

theorem cos_dist (p q : S3) : cos (dist p q) = ⟪p.v, q.v⟫ := by
  rw [dist_eq, cos_angle, p.norm_v, q.norm_v]; simp

/-- There are no larger distances than `π`. -/
theorem dist_le_pi (p q : S3) : dist p q ≤ π := angle_le_pi _ _

lemma norm_sub_sq (p q : S3) : ‖p.v - q.v‖ ^ 2 = 2 - 2 * cos (dist p q) := by
  rw [cos_dist, @norm_sub_sq_real, p.norm_v, q.norm_v]; ring

noncomputable instance : MetricSpace S3 where
  dist_self p := angle_self (norm_ne_zero_iff.1 (by rw [p.norm_v]; exact one_ne_zero))
  dist_comm p q := angle_comm _ _
  dist_triangle p q r := angle_triangle p.norm_v q.norm_v r.norm_v
  eq_of_dist_eq_zero {p q} h := by
    have h1 := norm_sub_sq p q
    rw [h, cos_zero, mul_one, sub_self] at h1
    exact S3.ext (sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h1)))

lemma norm_sub_le_dist (p q : S3) : ‖p.v - q.v‖ ≤ dist p q := by
  refine (pow_le_pow_iff_left₀ (norm_nonneg _) dist_nonneg two_ne_zero).1 ?_
  rw [norm_sub_sq]
  linarith [one_sub_sq_div_two_le_cos (x := dist p q)]

lemma v_injective : Function.Injective v := fun _ _ h => S3.ext h

/-- **The topology is that of `ℝ⁴`.** -/
theorem isEmbedding_v : IsEmbedding v := by
  refine ⟨isInducing_iff_nhds.2 fun p => ?_, v_injective⟩
  apply le_antisymm
  · rw [← Filter.map_le_iff_le_comap]
    change Filter.Tendsto v (𝓝 p) (𝓝 p.v)
    have h1 : Filter.Tendsto (fun q : S3 => dist q p) (𝓝 p) (𝓝 0) :=
      tendsto_iff_dist_tendsto_zero.1 Filter.tendsto_id
    exact tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun _ => dist_nonneg)
      (fun q => (dist_eq_norm q.v p.v).trans_le (norm_sub_le_dist q p)) h1)
  · rw [Metric.nhds_basis_ball.ge_iff]
    intro R hR
    rw [Filter.mem_comap]
    have hc : Continuous fun x : E4 => arccos ⟪x, p.v⟫ := by fun_prop
    have hd : ∀ q : S3, arccos ⟪q.v, p.v⟫ = dist q p := fun q => by
      rw [← cos_dist, arccos_cos dist_nonneg (dist_le_pi _ _)]
    refine ⟨{x | arccos ⟪x, p.v⟫ < R}, (isOpen_lt hc continuous_const).mem_nhds ?_, fun q hq => ?_⟩
    · change arccos ⟪p.v, p.v⟫ < R
      rw [hd, dist_self]; exact hR
    · rw [Metric.mem_ball, ← hd]; exact hq

/-- The point of Mathlib's sphere. -/
def toSphere (p : S3) : Metric.sphere (0 : E4) 1 := ⟨p.v, by rw [mem_sphere_zero_iff_norm, p.norm_v]⟩

lemma toSphere_surjective : Function.Surjective toSphere := fun x =>
  ⟨⟨x, mem_sphere_zero_iff_norm.1 x.2⟩, rfl⟩

theorem isClosedEmbedding_toSphere : IsClosedEmbedding toSphere := by
  refine ⟨IsEmbedding.of_comp ?_ continuous_subtype_val isEmbedding_v, ?_⟩
  · exact isEmbedding_v.continuous.subtype_mk _
  · rw [toSphere_surjective.range_eq]; exact isClosed_univ

/-- **A ball** in terms of the inner product. -/
lemma mem_ball_iff (p q : S3) {R : ℝ} (hR : 0 < R) (hRπ : R ≤ π) :
    q ∈ Metric.ball p R ↔ cos R < ⟪p.v, q.v⟫ := by
  rw [Metric.mem_ball, dist_comm, ← cos_dist]
  exact (strictAntiOn_cos.lt_iff_gt ⟨hR.le, hRπ⟩ ⟨dist_nonneg, dist_le_pi _ _⟩).symm

end S3

end QOU.FluidDynamics
