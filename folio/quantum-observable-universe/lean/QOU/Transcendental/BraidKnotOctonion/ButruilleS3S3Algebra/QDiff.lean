import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.Rep
import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart

/-!
# The action on the gnomonic coordinates as a function of the linear map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.qDiff_apply`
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

end QOU.Eightfold.ButruilleNK.SU2
