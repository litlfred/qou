import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.LmulC

/-!
# The scalar product of the quaternions as a continuous bilinear map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.qdotC_apply`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open NormedSpace

/-- The representation of `SU(2)` on the quaternions. -/
noncomputable def rep1 : SU 2 →* EndQ where
  toFun p := lmulC (quat p)
  map_one' := ContinuousLinearMap.ext fun x => by rw [quat_one]; exact lmul_one x
  map_mul' p q := ContinuousLinearMap.ext fun x => by rw [quat_mul]; exact lmul_lmul _ _ x

/-- The scalar product as a continuous bilinear map. -/
noncomputable def qdotC : Quat →L[ℝ] Quat →L[ℝ] ℝ := LinearMap.toContinuousLinearMap
  (LinearMap.toContinuousLinearMap.toLinearMap ∘ₗ LinearMap.mk₂ ℝ qdot
    (fun x y z => by simp [qdot]; ring) (fun c x y => by simp [qdot]; ring)
    (fun x y z => by simp [qdot]; ring) fun c x y => by simp [qdot]; ring)

theorem qdotC_apply (x y : Quat) : qdotC x y = qdot x y := rfl

end QOU.Eightfold.ButruilleNK.SU2
