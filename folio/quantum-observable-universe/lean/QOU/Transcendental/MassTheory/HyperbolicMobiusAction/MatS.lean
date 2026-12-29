import QOU.Transcendental.MassTheory.HyperbolicMobiusAction.Translation

/-!
# `HyperbolicMobiusAction`, step 6 of 8: `isVolumeIsometry_matS`

Split from `QOU.Transcendental.MassTheory.HyperbolicMobiusAction` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra is in
`QOU.Core.QuaternionPoincareExtension`; the file's overview is in `HyperbolicMobiusAction.lean`.

Archimedean step: T3 isVolumeIsometry_matS
-/

namespace QOU.Archimedean.HyperbolicMobius

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume
open QOU.Core.UnitSphereInversion (inversion nsq nsq_pos_of_mem inversion_mem inversion_inversion)

/-- `reflX` as a continuous linear map. -/
noncomputable def reflXL : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) :=
  LinearMap.toContinuousLinearMap (Matrix.toLin' !![-1, 0, 0; 0, 1, 0; 0, 0, 1])

/-- `S` (the inversion in the unit sphere followed by `x ↦ −x`) preserves `hypVolume`
(`hypVolume_inversion_image`, `hypVolume_linear_image`). -/
theorem isVolumeIsometry_matS : IsVolumeIsometry (fun p => reflX (inversion p)) := by
  have reflXL_apply : ∀ p, reflXL p = reflX p := fun p => by
    ext i; fin_cases i <;> simp [reflXL, reflX, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  have hinvEq : (inversion : (Fin 3 → ℝ) → Fin 3 → ℝ) = fun x => (nsq x)⁻¹ • x := by
    funext x; simp only [inversion, Ring.inverse_eq_inv']
  have hnsq : Continuous (nsq : (Fin 3 → ℝ) → ℝ) := by
    unfold nsq; fun_prop
  have hcont : ContinuousOn (inversion : (Fin 3 → ℝ) → Fin 3 → ℝ) upperHalfSpace := by
    rw [hinvEq]
    exact (hnsq.continuousOn.inv₀ fun x hx => (nsq_pos_of_mem (x := x) hx).ne').smul
      continuousOn_id
  have hrefl : Continuous (reflX : (Fin 3 → ℝ) → Fin 3 → ℝ) := by
    have : (reflX : (Fin 3 → ℝ) → Fin 3 → ℝ) = reflXL := funext fun p => (reflXL_apply p).symm
    rw [this]; exact reflXL.continuous
  have hinvol : ∀ x ∈ upperHalfSpace, inversion (inversion x) = x := fun x hx =>
    inversion_inversion (nsq_pos_of_mem (x := x) hx).ne'.isUnit
  refine ⟨fun p hp => ?_, hrefl.comp_continuousOn hcont, ?_, ?_⟩
  · show 0 < reflX (inversion p) 2
    exact inversion_mem (x := p) hp (nsq_pos_of_mem (x := p) hp).ne'.isUnit
  · intro x hx y hy hxy
    have h := congrArg reflX hxy
    simp only [reflX_reflX] at h
    rw [← hinvol x hx, ← hinvol y hy, h]
  · intro A hA hAH
    have hmeas : MeasurableSet (inversion '' A) :=
      hA.image_of_continuousOn_injOn (hcont.mono hAH) (fun x hx y hy hxy => by
        rw [← hinvol x (hAH hx), ← hinvol y (hAH hy), hxy])
    rw [show (fun p => reflX (inversion p)) '' A = reflX '' (inversion '' A) from
      image_image _ _ _ |>.symm]
    have hL : reflX '' (inversion '' A) = reflXL '' (inversion '' A) :=
      image_congr fun p _ => (reflXL_apply p).symm
    rw [hL, hypVolume_linear_image (L := reflXL) ?_ ?_ ?_ hmeas,
      hypVolume_inversion_image hA hAH]
    · rw [ContinuousLinearMap.det, reflXL, LinearMap.coe_toContinuousLinearMap,
        LinearMap.det_toLin', Matrix.det_fin_three]
      simp
    · intro x; rw [reflXL_apply]; rfl
    · intro x y hxy
      rw [reflXL_apply, reflXL_apply] at hxy
      rw [← reflX_reflX x, hxy, reflX_reflX]

end QOU.Archimedean.HyperbolicMobius
