import Mathlib.Analysis.Complex.UpperHalfPlane.Metric

/-!
# Hyperbolic 3-space, upper half-space model

`H3` is the set of pairs `(z, t)`, `z ∈ ℂ`, `t > 0`, with the distance
`cosh d = 1 + (|z - z'|² + (t - t')²) / (2 t t')` of the metric `(|dz|² + dt²)/t²` (`cosh_dist`).
The distance of two points is that of the points `i t` and `|z - z'| + i t'` of the upper half-plane,
which gives the triangle inequality. The topology is that of `ℂ × ℝ` (`isOpenEmbedding_coords`).

Used for the hyperbolic clause of DeTurck and Gluck, Theorem 7
(`QOU/Transcendental/FluidDynamics/DeTurckGluckS3H3`).

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

/-- Hyperbolic 3-space, upper half-space model. -/
@[ext]
structure H3 where
  z : ℂ
  t : ℝ
  pos : 0 < t

namespace H3

/-- The point `a + i t` of the upper half-plane. -/
def pt (a t : ℝ) (ht : 0 < t) : ℍ := ⟨⟨a, t⟩, ht⟩

lemma cosh_dist_pt (a b s t : ℝ) (hs : 0 < s) (ht : 0 < t) :
    Real.cosh (dist (pt a s hs) (pt b t ht)) = 1 + ((a - b) ^ 2 + (s - t) ^ 2) / (2 * s * t) := by
  rw [UpperHalfPlane.cosh_dist, Complex.dist_eq, Complex.sq_norm, Complex.normSq_apply]
  change 1 + ((a - b) * (a - b) + (s - t) * (s - t)) / (2 * s * t) = _
  ring

noncomputable instance : Dist H3 := ⟨fun p q => dist (pt 0 p.t p.pos) (pt ‖p.z - q.z‖ q.t q.pos)⟩

lemma dist_def (p q : H3) : dist p q = dist (pt 0 p.t p.pos) (pt ‖p.z - q.z‖ q.t q.pos) := rfl

/-- **The distance** of the metric `(|dz|² + dt²)/t²`. -/
theorem cosh_dist (p q : H3) :
    Real.cosh (dist p q) = 1 + (‖p.z - q.z‖ ^ 2 + (p.t - q.t) ^ 2) / (2 * p.t * q.t) := by
  rw [dist_def, cosh_dist_pt, zero_sub, neg_sq]

lemma dist_nonneg' (p q : H3) : 0 ≤ dist p q := by rw [dist_def]; exact dist_nonneg

lemma le_of_cosh_le {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : Real.cosh a ≤ Real.cosh b) : a ≤ b := by
  rwa [Real.cosh_le_cosh, abs_of_nonneg ha, abs_of_nonneg hb] at h

lemma eq_of_dist_eq_zero' {p q : H3} (h : dist p q = 0) : p = q := by
  have h1 := cosh_dist p q
  have hp := p.pos
  have hq := q.pos
  rw [h, Real.cosh_zero, left_eq_add, div_eq_zero_iff] at h1
  have h2 : ‖p.z - q.z‖ ^ 2 + (p.t - q.t) ^ 2 = 0 := h1.resolve_right (by positivity)
  have h3 : ‖p.z - q.z‖ ^ 2 = 0 := by nlinarith [sq_nonneg ‖p.z - q.z‖, sq_nonneg (p.t - q.t)]
  have h4 : (p.t - q.t) ^ 2 = 0 := by nlinarith [sq_nonneg ‖p.z - q.z‖, sq_nonneg (p.t - q.t)]
  exact H3.ext (sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h3)))
    (sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h4))

noncomputable instance : MetricSpace H3 where
  dist_self p := by rw [dist_def, sub_self, norm_zero, dist_self]
  dist_comm p q := by
    refine le_antisymm (le_of_cosh_le (dist_nonneg' _ _) (dist_nonneg' _ _) (le_of_eq ?_))
      (le_of_cosh_le (dist_nonneg' _ _) (dist_nonneg' _ _) (le_of_eq ?_)) <;>
    · rw [cosh_dist, cosh_dist, norm_sub_rev]; ring
  dist_triangle p q r := by
    have e2 : dist q r = dist (pt ‖p.z - q.z‖ q.t q.pos)
        (pt (‖p.z - q.z‖ + ‖q.z - r.z‖) r.t r.pos) := by
      refine le_antisymm (le_of_cosh_le (dist_nonneg' _ _) dist_nonneg (le_of_eq ?_))
        (le_of_cosh_le dist_nonneg (dist_nonneg' _ _) (le_of_eq ?_)) <;>
      · rw [cosh_dist, cosh_dist_pt]; ring
    have h : dist p r ≤ dist (pt 0 p.t p.pos) (pt (‖p.z - q.z‖ + ‖q.z - r.z‖) r.t r.pos) := by
      refine le_of_cosh_le (dist_nonneg' _ _) dist_nonneg ?_
      have hp := p.pos
      have hr := r.pos
      rw [cosh_dist, cosh_dist_pt, zero_sub, neg_sq]
      have h1 : ‖p.z - r.z‖ ≤ ‖p.z - q.z‖ + ‖q.z - r.z‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
      gcongr
    rw [e2]
    exact h.trans (dist_triangle _ _ _)
  eq_of_dist_eq_zero := eq_of_dist_eq_zero'

/-- The coordinates. -/
def coords (p : H3) : ℂ × ℝ := (p.z, p.t)

lemma coords_injective : Function.Injective coords := fun _ _ h =>
  H3.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

lemma range_coords : range coords = {x : ℂ × ℝ | 0 < x.2} := by
  ext x
  constructor
  · rintro ⟨p, rfl⟩; exact p.pos
  · intro h; exact ⟨⟨x.1, x.2, h⟩, rfl⟩

/-- **A ball** is given by one inequality in the coordinates. -/
lemma mem_ball_iff (p q : H3) {R : ℝ} (hR : 0 < R) :
    q ∈ Metric.ball p R ↔
      ‖q.z - p.z‖ ^ 2 < 2 * q.t * p.t * Real.cosh R - q.t ^ 2 - p.t ^ 2 := by
  have hp := p.pos
  have hq := q.pos
  have h1 : dist q p < R ↔ Real.cosh (dist q p) < Real.cosh R := by
    rw [Real.cosh_lt_cosh, abs_of_nonneg (dist_nonneg' _ _), abs_of_pos hR]
  rw [Metric.mem_ball, h1, cosh_dist, ← lt_sub_iff_add_lt', div_lt_iff₀ (by positivity)]
  constructor <;> intro h <;> nlinarith

/-- **The topology is that of the coordinates.** -/
theorem isOpenEmbedding_coords : IsOpenEmbedding coords := by
  have hopen : IsOpen {x : ℂ × ℝ | 0 < x.2} := isOpen_lt continuous_const continuous_snd
  refine ⟨⟨isInducing_iff_nhds.2 fun p => ?_, coords_injective⟩, by rw [range_coords]; exact hopen⟩
  apply le_antisymm
  · -- the coordinates are continuous
    rw [← Filter.map_le_iff_le_comap]
    change Filter.Tendsto coords (𝓝 p) (𝓝 (coords p))
    refine tendsto_iff_dist_tendsto_zero.2 ?_
    have hbound : ∀ q : H3, dist (coords q) (coords p) ≤ p.t * (Real.exp (dist q p) - 1) := by
      intro q
      have h := UpperHalfPlane.dist_coe_le (pt ‖p.z - q.z‖ q.t q.pos) (pt 0 p.t p.pos)
      have e : dist (pt ‖p.z - q.z‖ q.t q.pos) (pt 0 p.t p.pos) = dist q p := by
        rw [dist_comm q p, dist_def, dist_comm]
      rw [e] at h
      refine le_trans ?_ h
      have h1 := Complex.abs_re_le_norm
        ((pt ‖p.z - q.z‖ q.t q.pos : ℂ) - (pt 0 p.t p.pos : ℂ))
      have h2 := Complex.abs_im_le_norm
        ((pt ‖p.z - q.z‖ q.t q.pos : ℂ) - (pt 0 p.t p.pos : ℂ))
      change |‖p.z - q.z‖ - 0| ≤ _ at h1
      change |q.t - p.t| ≤ _ at h2
      rw [sub_zero, abs_norm] at h1
      rw [Prod.dist_eq, Complex.dist_eq (pt ‖p.z - q.z‖ q.t q.pos : ℂ)]
      refine max_le ?_ h2
      change dist q.z p.z ≤ _
      rw [dist_comm, Complex.dist_eq]
      exact h1
    refine squeeze_zero (fun _ => dist_nonneg) hbound ?_
    have h1 : Filter.Tendsto (fun q : H3 => dist q p) (𝓝 p) (𝓝 0) :=
      tendsto_iff_dist_tendsto_zero.1 Filter.tendsto_id
    have h2 := ((Real.continuous_exp.tendsto 0).comp h1).sub_const 1 |>.const_mul p.t
    simpa using h2
  · -- balls are open in the coordinates
    rw [Metric.nhds_basis_ball.ge_iff]
    intro R hR
    rw [Filter.mem_comap]
    refine ⟨{x : ℂ × ℝ | ‖x.1 - p.z‖ ^ 2 < 2 * x.2 * p.t * Real.cosh R - x.2 ^ 2 - p.t ^ 2},
      IsOpen.mem_nhds (isOpen_lt (by fun_prop) (by fun_prop)) ?_, fun q (hq : _ < _) =>
        (mem_ball_iff p q hR).2 hq⟩
    exact (mem_ball_iff p p hR).1 (Metric.mem_ball_self hR)

end H3

end QOU.FluidDynamics
