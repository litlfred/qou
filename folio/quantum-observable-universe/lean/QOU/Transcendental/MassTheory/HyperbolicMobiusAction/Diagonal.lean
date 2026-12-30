import QOU.Transcendental.MassTheory.HyperbolicMobiusAction.MatS

/-!
# `HyperbolicMobiusAction`, step 7 of 8: `isVolumeIsometry_diagonal`

Split from `QOU.Transcendental.MassTheory.HyperbolicMobiusAction` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra is in
`QOU.Core.QuaternionPoincareExtension`; the file's overview is in `HyperbolicMobiusAction.lean`.

Archimedean step: T3 isVolumeIsometry_diagonal
-/

namespace QOU.Archimedean.HyperbolicMobius

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume

/-- The linear map of `Δ(c, c⁻¹)`, `(z, t) ↦ (c² z, |c|² t)`, as a continuous linear map. -/
noncomputable def diagLin (c : ℂ) : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) :=
  LinearMap.toContinuousLinearMap (Matrix.toLin' !![c.re ^ 2 - c.im ^ 2, -(2 * c.re * c.im), 0;
    2 * c.re * c.im, c.re ^ 2 - c.im ^ 2, 0; 0, 0, c.re ^ 2 + c.im ^ 2])

/-- A diagonal `Δ(c, c⁻¹)` preserves `hypVolume`: Lebesgue measure scales by `|c|⁶`, the
density by `|c|⁻⁶` (`hypVolume_linear_image_scale`). -/
theorem isVolumeIsometry_diagonal {c : ℂ} (hc : c ≠ 0) : IsVolumeIsometry (diagMap c) := by
  have hfun : ⇑(diagLin c) = diagMap c := by
    funext p; rw [diagMap_apply]
    ext i; fin_cases i <;> (simp [diagLin, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; try ring)
  have hn : 0 < c.re ^ 2 + c.im ^ 2 :=
    QOU.Core.QuaternionPoincare.cqEmb.normSq_horiz_pos (mul_inv_cancel₀ hc)
  have hdetEq : (diagLin c).det = (c.re ^ 2 + c.im ^ 2) ^ 3 := by
    rw [ContinuousLinearMap.det, diagLin, LinearMap.coe_toContinuousLinearMap,
      LinearMap.det_toLin', Matrix.det_fin_three]
    simp
    ring
  have hdet : (diagLin c).det ≠ 0 := by rw [hdetEq]; positivity
  have hinj : Function.Injective (diagLin c) := by
    have hu : IsUnit (LinearMap.det (diagLin c : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ))) :=
      (show LinearMap.det (diagLin c : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) ≠ 0 from hdet).isUnit
    exact ((Module.End.isUnit_iff _).mp (LinearMap.isUnit_iff_isUnit_det _ |>.mpr hu)).1
  rw [← hfun]
  refine ⟨fun p hp => ?_, (diagLin c).continuous.continuousOn, hinj.injOn, ?_⟩
  · show 0 < diagLin c p 2
    rw [hfun, diagMap_apply]
    exact mul_pos hn hp
  · intro A hA _
    exact hypVolume_linear_image_scale hn (by rw [hdetEq, abs_of_pos (by positivity)])
      (fun x => by rw [hfun, diagMap_apply]; rfl) hinj hA

end QOU.Archimedean.HyperbolicMobius
