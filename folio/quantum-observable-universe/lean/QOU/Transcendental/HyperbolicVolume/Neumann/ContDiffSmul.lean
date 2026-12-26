import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian

/-!
# `SL(2, ℂ)` acts on `ℍ³` by smooth maps

As for the Jacobian determinant, it is enough to check translations, `S` and diagonal matrices.

Archimedean step: T3 contDiffAt_poincareExt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set ContDiff
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Core.QuaternionPoincare (cqEmb real_pos_isUnit complex_eq_zero_or_isUnit)
open QOU.Core.UnitSphereInversion (inversion nsq nsq_pos_of_mem)

/-- **An element of `SL(2, ℂ)` acts by a smooth map.** -/
theorem contDiffAt_poincareExt {g : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det = 1) : ∀ p ∈ upperHalfSpace,
    ContDiffAt ℝ ∞ (poincareExt g) p := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have reflXL_apply : ∀ p, reflXL p = QOU.Core.QuaternionPoincare.reflX p := fun p => by
    ext i; fin_cases i <;> simp [reflXL, QOU.Core.QuaternionPoincare.reflX, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  refine QOU.Core.QuaternionPoincare.det_one_induction complex_eq_zero_or_isUnit (fun g => ∀ p ∈ upperHalfSpace,
    ContDiffAt ℝ ∞ (poincareExt g) p) ?_ ?_ ?_ ?_ hg
  · intro g h hg hh hG hH p hp
    refine ((hG _ (poincareExt_mapsTo hh hp)).comp p (hH p hp)).congr_of_eventuallyEq ?_
    filter_upwards [hopen.mem_nhds hp] with q hq using poincareExt_mul hg hh hq
  · intro s p _
    show ContDiffAt ℝ ∞ (poincareExt _) p
    rw [poincareExt_translation]
    exact contDiffAt_const.add contDiffAt_id
  · intro p hp
    have h0 := (nsq_pos_of_mem (x := p) hp).ne'
    have h1 : ContDiffAt ℝ ∞ inversion p := by
      have h2 : (inversion : (Fin 3 → ℝ) → _) = fun q => (nsq q)⁻¹ • q := funext fun q => by rw [inversion, Ring.inverse_eq_inv']
      rw [h2]
      refine ContDiffAt.smul (ContDiffAt.inv ?_ h0) contDiffAt_id
      unfold nsq
      fun_prop
    refine (reflXL.contDiff.contDiffAt.comp p h1).congr_of_eventuallyEq ?_
    filter_upwards [hopen.mem_nhds hp] with q hq
    rw [Function.comp_apply, reflXL_apply]
    exact cqEmb.poincareExt_matS (real_pos_isUnit _ (nsq_pos_of_mem (x := q) hq))
  · intro c c' hc p hp
    have h : poincareExt (QOU.Core.MobiusDivisionRing.diagonal c c') = diagMap c := cqEmb.poincareExt_diagonal hc
    show ContDiffAt ℝ ∞ (poincareExt _) p
    have hfun : ⇑(diagLin c) = diagMap c := by
      funext p; rw [diagMap_apply]
      ext i; fin_cases i <;> (simp [diagLin, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; try ring)
    rw [h, ← hfun]
    exact (diagLin c).contDiff.contDiffAt

end QOU.HyperbolicVolume.Neumann
