import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.Rep
import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart

/-!
# The left multiplication in the gnomonic chart

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.hasFDerivAt_gnomonic_mul`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology

/-- The image of the base point. -/
noncomputable def qPt (A : EndQ) : V3 := (A (1, 0)).1⁻¹ • (A (1, 0)).2

/-- The differential at the base point. -/
noncomputable def qDiff (A : EndQ) : V3 →ₗ[ℝ] V3 where
  toFun w := (A (1, 0)).1⁻¹ • ((A (0, w)).2 - ((A (0, w)).1 * (A (1, 0)).1⁻¹) • (A (1, 0)).2)
  map_add' v w := by
    have h : A (0, v + w) = A (0, v) + A (0, w) := by rw [← map_add]; simp
    rw [h, Prod.fst_add, Prod.snd_add]; module
  map_smul' c w := by
    have h : A (0, c • w) = c • A (0, w) := by rw [← map_smul]; simp
    rw [h, Prod.smul_fst, Prod.smul_snd, RingHom.id_apply, smul_eq_mul]; module

theorem qDiff_apply (A : EndQ) (w : V3) : qDiff A w =
    (A (1, 0)).1⁻¹ • ((A (0, w)).2 - ((A (0, w)).1 * (A (1, 0)).1⁻¹) • (A (1, 0)).2) := rfl

theorem rep1_one (p : SU 2) : rep1 p (1, 0) = (re p, im p) := lmul_apply_one (quat p)

theorem rep1_vec (p : SU 2) (w : V3) :
    rep1 p (0, w) = (-dotProduct (im p) w, re p • w + crossProduct (im p) w) := by
  refine (lmulC_apply _ _).trans ?_
  refine quat_ext ?_ ?_ ?_ ?_ <;>
    simp [lmul_apply, qmul, quat, cross_apply, dotV]

/-- **The left multiplication near the base point.** -/
theorem hasFDerivAt_gnomonic_mul {p : SU 2} (hp : re p ≠ 0) :
    HasFDerivAt (fun u : V3 => gnomonic (p * gnomonic.symm u))
      (LinearMap.toContinuousLinearMap (qDiff (rep1 p))) 0 := by
  have h1 : (fun u : V3 => gnomonic (p * gnomonic.symm u)) = fun u =>
      (re p - dotL (im p) u)⁻¹ •
        ((re p • ContinuousLinearMap.id ℝ V3 + crossL (im p)) u + im p) := by
    funext u
    rw [gnomonic_mul]
    change _ = (re p - dotProduct (im p) u)⁻¹ • (re p • u + crossProduct (im p) u + im p)
    rw [add_right_comm]
  have h0 : re p - dotL (im p) (0 : V3) ≠ 0 := by rwa [map_zero, sub_zero]
  rw [h1]
  have h2 := ((hasDerivAt_inv h0).comp_hasFDerivAt (0 : V3)
    (((dotL (im p)).hasFDerivAt (x := (0 : V3))).const_sub (re p))).smul
    (((re p • ContinuousLinearMap.id ℝ V3 + crossL (im p)).hasFDerivAt (x := (0 : V3))).add_const
      (im p))
  refine h2.congr_fderiv ?_
  ext1 w
  change _ = qDiff (rep1 p) w
  rw [qDiff_apply, rep1_one, rep1_vec]
  simp [crossL_apply, dotL_apply]
  module

end QOU.Eightfold.ButruilleNK.SU2
