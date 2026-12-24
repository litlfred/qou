import QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation

/-!
# The inverse of the stereographic projection from a point of the 3-sphere

`unst p : ℝ³ → S³ ∖ {p}` is the inverse of `stereo p`. Both maps are smooth, so smooth regular curves correspond to smooth regular curves.

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- The square of the length. -/
def sqL (y : E3) : ℝ := y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2

lemma sqL_nonneg (y : E3) : 0 ≤ sqL y := by unfold sqL; positivity

lemma sqL_eq (y : E3) : sqL y = ‖(WithLp.toLp 2 y : EuclideanSpace ℝ (Fin 3))‖ ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]; simp [sqL]

/-- The vector of the inverse stereographic projection. -/
noncomputable def unstV (p : E4) (y : E3) : E4 := (sqL y + 1)⁻¹ • ((2 : ℝ) • frame (-p) (WithLp.toLp 2 y) + (sqL y - 1) • p)

lemma inner_frame_neg {p : E4} (a : EuclideanSpace ℝ (Fin 3)) : inner ℝ p (frame (-p) a) = 0 := by
  have := inner_frame (-p) a
  rwa [inner_neg_left, neg_eq_zero] at this

lemma norm_unstV (p : S3) (y : E3) : ‖unstV p.v y‖ = 1 := by
  have h := sqL_nonneg y
  have e : ‖(2 : ℝ) • frame (-p.v) (WithLp.toLp 2 y) + (sqL y - 1) • p.v‖ ^ 2 = (sqL y + 1) ^ 2 := by
    rw [norm_add_sq_real, norm_smul, norm_smul, norm_frame (by rw [norm_neg, p.norm_v]), p.norm_v, real_inner_smul_left, real_inner_smul_right, real_inner_comm,
      inner_frame_neg, mul_pow, ← sqL_eq]
    simp only [Real.norm_eq_abs, mul_one, mul_zero, add_zero, sq_abs]; ring
  have e' := (sq_eq_sq₀ (norm_nonneg _) (by linarith)).1 e
  rw [unstV, norm_smul, e', Real.norm_of_nonneg (inv_nonneg.2 (by linarith)), inv_mul_cancel₀ (by linarith)]

/-- The inverse of the stereographic projection from `p`. -/
noncomputable def unst (p : S3) (y : E3) : S3 := ⟨unstV p.v y, norm_unstV p y⟩

lemma one_sub_inner_unst (p : S3) (y : E3) : 1 - inner ℝ p.v (unst p y).v = 2 * (sqL y + 1)⁻¹ := by
  have h := sqL_nonneg y
  have h' : sqL y + 1 ≠ 0 := by linarith
  show 1 - inner ℝ p.v (unstV p.v y) = _
  rw [unstV, real_inner_smul_right, inner_add_right, real_inner_smul_right, real_inner_smul_right, inner_frame_neg, real_inner_self_eq_norm_sq, p.norm_v]
  field_simp; ring

lemma unst_ne (p : S3) (y : E3) : unst p y ≠ p := fun e => by
  have h := one_sub_inner_unst p y
  have h' := sqL_nonneg y
  rw [e, real_inner_self_eq_norm_sq, p.norm_v] at h
  have : 0 < 2 * (sqL y + 1)⁻¹ := by positivity
  norm_num at h; linarith

lemma stereo_unst (p : S3) (y : E3) : stereo p (unst p y) = y := by
  have h := sqL_nonneg y
  have h' : sqL y + 1 ≠ 0 := by linarith
  have c : comp (-p.v) (unstV p.v y) = (2 * (sqL y + 1)⁻¹) • WithLp.toLp 2 y := by
    have := comp_self (-p.v)
    rw [map_neg, neg_eq_zero] at this
    rw [unstV, map_smul, map_add, map_smul, map_smul, comp_frame (by rw [norm_neg, p.norm_v]), this, smul_zero, add_zero, smul_smul, mul_comm]
  ext i
  rw [stereo, one_sub_inner_unst]
  show comp (-p.v) (unstV p.v y) i / _ = _
  rw [c]
  show 2 * (sqL y + 1)⁻¹ * y i / _ = _
  field_simp

lemma unst_stereo {p x : S3} (h : x ≠ p) : unst p (stereo p x) = x := stereo_inj (unst_ne _ _) h (stereo_unst _ _)

lemma contDiff_sqL {n : WithTop ℕ∞} : ContDiff ℝ n sqL := by unfold sqL; fun_prop

lemma contDiff_unstV {n : WithTop ℕ∞} (p : E4) : ContDiff ℝ n (unstV p) := by
  have h1 : ContDiff ℝ n fun y : E3 => (sqL y + 1)⁻¹ := (contDiff_sqL.add contDiff_const).inv fun y => by linarith [sqL_nonneg y]
  have h2 : ContDiff ℝ n fun y : E3 => frame (-p) (WithLp.toLp 2 y) :=
    ((frame (-p)).toContinuousLinearMap.comp (PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin 3 => ℝ).symm.toContinuousLinearMap).contDiff
  exact h1.smul ((contDiff_const.smul h2).add ((contDiff_sqL.sub contDiff_const).smul contDiff_const))

lemma continuous_unst (p : S3) : Continuous (unst p) := isEmbedding_v.continuous_iff.2 (contDiff_unstV (n := 0) p.v).continuous

/-- The formula for the stereographic projection on vectors. -/
noncomputable def stE (p : E4) (x : E4) : E3 := fun i => comp (-p) x i / (1 - inner ℝ p x)

lemma one_sub_inner_ne {p x : S3} : x ≠ p ↔ 1 - inner ℝ p.v x.v ≠ 0 := by
  rw [sub_ne_zero, ne_comm (a := (1 : ℝ)), not_iff_not, inner_eq_one_iff_of_norm_one p.norm_v x.norm_v]
  exact ⟨fun h => by rw [h], fun h => S3.ext h.symm⟩

lemma contDiffAt_stE {n : WithTop ℕ∞} {p x : E4} (h : 1 - inner ℝ p x ≠ 0) : ContDiffAt ℝ n (stE p) x := by
  refine contDiffAt_pi.2 fun i => ContDiffAt.div ?_ (contDiffAt_const.sub (innerSL ℝ p).contDiff.contDiffAt) h
  exact ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) i).comp (coordL p)).contDiff.contDiffAt

/-- The stereographic image of a smooth curve is smooth. -/
lemma contDiffAt_stereo {c : ℝ → S3} (h : ContDiff ℝ 1 fun s => (c s).v) {p : S3} {s : ℝ} (hp : c s ≠ p) : ContDiffAt ℝ 1 (fun s => stereo p (c s)) s :=
  ContDiffAt.comp (g := stE p.v) (f := fun s => (c s).v) s (contDiffAt_stE (one_sub_inner_ne.1 hp)) h.contDiffAt

/-- The stereographic image of a regular curve is regular. -/
lemma deriv_stereo_ne {c : ℝ → S3} (h : ContDiff ℝ 1 fun s => (c s).v) {p : S3} {s : ℝ} (hp : c s ≠ p) (hr : deriv (fun s => (c s).v) s ≠ 0) :
    deriv (fun s => stereo p (c s)) s ≠ 0 := fun e => hr <| by
  have h1 := ((contDiffAt_stereo h hp).differentiableAt le_rfl).hasDerivAt
  rw [e] at h1
  have h2 := ((contDiff_unstV (n := 1) p.v).contDiffAt.differentiableAt le_rfl).hasFDerivAt (x := stereo p (c s)) |>.comp_hasDerivAt s h1
  rw [map_zero] at h2
  have cc : Continuous c := isEmbedding_v.continuous_iff.2 h.continuous
  refine (h2.congr_of_eventuallyEq ?_).deriv
  filter_upwards [cc.continuousAt.eventually_ne hp] with t ht
  exact (congrArg S3.v (unst_stereo ht)).symm

lemma continuousAt_stereo {p x : S3} (h : x ≠ p) : ContinuousAt (stereo p) x :=
  ContinuousAt.comp (g := stE p.v) (f := S3.v) (contDiffAt_stE (n := 0) (one_sub_inner_ne.1 h)).continuousAt isEmbedding_v.continuous.continuousAt

end QOU.TripleLinking
