import QOU.Transcendental.MassTheory.HyperbolicMobiusAction.PoincareExt
import QOU.Transcendental.MassTheory.HyperbolicVolumeInversion.HasFDerivAtInversion

/-!
# The Jacobian determinant of an element of `SL(2, ℂ)` on `ℍ³`

`det (Dg(p)) · p₂³ = (g p)₂³`. So the elements of `SL(2, ℂ)` preserve the orientation, and `dx dy dt / t³` is invariant as a form and
not only as a measure. As for the measure, it is enough to check translations, `S` and diagonal matrices.

Archimedean step: T3 hasFDerivAt_poincareExt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Core.QuaternionPoincare (cqEmb real_pos_isUnit complex_eq_zero_or_isUnit)
open QOU.Core.UnitSphereInversion (inversion nsq nsq_pos_of_mem)

/-- **The Jacobian determinant of an element of `SL(2, ℂ)`.** -/
theorem hasFDerivAt_poincareExt {g : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det = 1) : ∀ p ∈ upperHalfSpace,
    ∃ L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ), HasFDerivAt (poincareExt g) L p ∧ L.det * p 2 ^ 3 = poincareExt g p 2 ^ 3 := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have reflXL_apply : ∀ p, reflXL p = QOU.Core.QuaternionPoincare.reflX p := fun p => by
    ext i; fin_cases i <;> simp [reflXL, QOU.Core.QuaternionPoincare.reflX, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  refine QOU.Core.QuaternionPoincare.det_one_induction complex_eq_zero_or_isUnit (fun g => ∀ p ∈ upperHalfSpace,
    ∃ L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ), HasFDerivAt (poincareExt g) L p ∧ L.det * p 2 ^ 3 = poincareExt g p 2 ^ 3) ?_ ?_ ?_ ?_ hg
  · intro g h hg hh hG hH p hp
    obtain ⟨L, h1, h2⟩ := hH p hp
    obtain ⟨M, h3, h4⟩ := hG _ (poincareExt_mapsTo hh hp)
    refine ⟨M.comp L, (h3.comp p h1).congr_of_eventuallyEq ?_, ?_⟩
    · filter_upwards [hopen.mem_nhds hp] with q hq using poincareExt_mul hg hh hq
    · rw [poincareExt_mul hg hh hp, ← h4, ← h2]
      have : (M.comp L).det = M.det * L.det := LinearMap.det_comp _ _
      rw [this, mul_assoc]
  · intro s p _
    refine ⟨ContinuousLinearMap.id ℝ _, ?_, ?_⟩
    · show HasFDerivAt (poincareExt _) _ p
      rw [poincareExt_translation]
      exact (hasFDerivAt_id p).const_add _
    · show _ = poincareExt _ p 2 ^ 3
      have h1 : (ContinuousLinearMap.id ℝ (Fin 3 → ℝ)).det = 1 := LinearMap.det_id
      rw [poincareExt_translation, h1, one_mul]
      simp [QOU.Core.QuaternionPoincare.HorizontalEmbedding.horiz]
  · intro p hp
    have h0 := (nsq_pos_of_mem (x := p) hp).ne'
    refine ⟨reflXL.comp (inversionDeriv p), (reflXL.hasFDerivAt.comp p (hasFDerivAt_inversion h0)).congr_of_eventuallyEq ?_, ?_⟩
    · filter_upwards [hopen.mem_nhds hp] with q hq
      rw [Function.comp_apply, reflXL_apply]
      exact cqEmb.poincareExt_matS (real_pos_isUnit _ (nsq_pos_of_mem (x := q) hq))
    · have h1 : (reflXL.comp (inversionDeriv p)).det = reflXL.det * (inversionDeriv p).det := LinearMap.det_comp _ _
      have h2 : reflXL.det = -1 := by
        rw [ContinuousLinearMap.det, reflXL, LinearMap.coe_toContinuousLinearMap, LinearMap.det_toLin', Matrix.det_fin_three]
        simp
      have h3 : poincareExt QOU.Core.MobiusDivisionRing.matS p 2 = (nsq p)⁻¹ * p 2 := by
        rw [show poincareExt QOU.Core.MobiusDivisionRing.matS p = _ from cqEmb.poincareExt_matS (real_pos_isUnit _
          (nsq_pos_of_mem (x := p) hp)), ← Ring.inverse_eq_inv']
        exact QOU.Core.UnitSphereInversion.inversion_apply_two p
      rw [h1, h2, det_inversionDeriv h0]
      show _ = poincareExt _ p 2 ^ 3
      rw [h3]
      ring
  · intro c c' hc p hp
    have h : poincareExt (QOU.Core.MobiusDivisionRing.diagonal c c') = diagMap c := cqEmb.poincareExt_diagonal hc
    show ∃ L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ), HasFDerivAt (poincareExt _) L p ∧ L.det * p 2 ^ 3 = poincareExt _ p 2 ^ 3
    rw [h]
    have hfun : ⇑(diagLin c) = diagMap c := by
      funext p; rw [diagMap_apply]
      ext i; fin_cases i <;> (simp [diagLin, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; try ring)
    refine ⟨diagLin c, hfun ▸ (diagLin c).hasFDerivAt, ?_⟩
    rw [diagMap_apply, ContinuousLinearMap.det, diagLin, LinearMap.coe_toContinuousLinearMap, LinearMap.det_toLin',
      Matrix.det_fin_three]
    simp
    ring

end QOU.HyperbolicVolume.Neumann
