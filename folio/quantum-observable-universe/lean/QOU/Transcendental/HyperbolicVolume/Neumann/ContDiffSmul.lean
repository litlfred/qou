import Mathlib.Analysis.Calculus.ContDiff.Operations
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply
import QOU.Transcendental.MassTheory.HyperbolicMobiusAction.PoincareExt
import QOU.Transcendental.MassTheory.HyperbolicVolumeInversion.HasFDerivAtInversion

/-!
# The action of `SL(2, ℂ)` on `ℍ³` is smooth, and its Jacobian determinant

`g` is a smooth map of `ℍ³`, and `det (Dg(p)) · p₂³ = (g p)₂³`. So the elements of `SL(2, ℂ)` preserve the orientation, and
`dx dy dt / t³` is invariant as a form and not only as a measure. As for the measure, it is enough to check translations, `S` and
diagonal matrices.

Archimedean step: T3 contDiffAt_poincareExt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set ContDiff
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Core.QuaternionPoincare (SL2C cqEmb real_pos_isUnit complex_eq_zero_or_isUnit)
open QOU.Core.UnitSphereInversion (inversion nsq nsq_pos_of_mem)

/-- **An element of `SL(2, ℂ)` acts by a smooth map**, with the Jacobian determinant `(g p)₂³ / p₂³`. -/
theorem contDiffAt_poincareExt (g : SL2C) : ∀ p ∈ upperHalfSpace,
    ContDiffAt ℝ ∞ (poincareExt g) p ∧ (fderiv ℝ (poincareExt g) p).det * p 2 ^ 3 = poincareExt g p 2 ^ 3 := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have hd : ∀ {f : (Fin 3 → ℝ) → Fin 3 → ℝ} {p}, ContDiffAt ℝ ∞ f p → HasFDerivAt f (fderiv ℝ f p) p := fun h =>
    (h.differentiableAt (by simp)).hasFDerivAt
  have hcomp : ∀ {f k l : (Fin 3 → ℝ) → Fin 3 → ℝ} {p}, ContDiffAt ℝ ∞ f (k p) → ContDiffAt ℝ ∞ k p → l =ᶠ[nhds p] f ∘ k →
      ContDiffAt ℝ ∞ l p ∧ (fderiv ℝ l p).det = (fderiv ℝ f (k p)).det * (fderiv ℝ k p).det := fun {f k l p} hf hk e => by
    refine ⟨(hf.comp p hk).congr_of_eventuallyEq e, ?_⟩
    rw [e.fderiv_eq, ((hd hf).comp p (hd hk)).fderiv]
    exact LinearMap.det_comp _ _
  refine QOU.Core.QuaternionPoincare.det_one_induction complex_eq_zero_or_isUnit (fun g => ∀ p ∈ upperHalfSpace,
    ContDiffAt ℝ ∞ (poincareExt g) p ∧ (fderiv ℝ (poincareExt g) p).det * p 2 ^ 3 = poincareExt g p 2 ^ 3) ?_ ?_ ?_ ?_ g.2
  · intro g h hg hh hG hH p hp
    obtain ⟨h1, h2⟩ := hH p hp
    obtain ⟨h3, h4⟩ := hG _ (poincareExt_mapsTo hh hp)
    obtain ⟨h5, h6⟩ := hcomp (l := poincareExt (g * h)) h3 h1 (by filter_upwards [hopen.mem_nhds hp] with q hq using poincareExt_mul hg hh hq)
    exact ⟨h5, by rw [h6, poincareExt_mul hg hh hp, ← h4, ← h2, mul_assoc]⟩
  · intro s p _
    show ContDiffAt ℝ ∞ (poincareExt _) p ∧ (fderiv ℝ (poincareExt _) p).det * p 2 ^ 3 = poincareExt _ p 2 ^ 3
    have h1 : (ContinuousLinearMap.id ℝ (Fin 3 → ℝ)).det = 1 := LinearMap.det_id
    rw [poincareExt_translation]
    refine ⟨contDiffAt_const.add contDiffAt_id, ?_⟩
    rw [fderiv_const_add, fderiv_id', h1, one_mul]
    simp [QOU.Core.QuaternionPoincare.HorizontalEmbedding.horiz]
  · intro p hp
    have h0 := (nsq_pos_of_mem (x := p) hp).ne'
    have h1 : ContDiffAt ℝ ∞ inversion p := by
      have h2 : (inversion : (Fin 3 → ℝ) → _) = fun q => (nsq q)⁻¹ • q := funext fun q => by rw [inversion, Ring.inverse_eq_inv']
      rw [h2]
      refine ContDiffAt.smul (ContDiffAt.inv ?_ h0) contDiffAt_id
      unfold nsq
      fun_prop
    let R : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) := ContinuousLinearMap.pi ![-ContinuousLinearMap.proj 0, ContinuousLinearMap.proj 1, ContinuousLinearMap.proj 2]
    have hR : ∀ q, R q = QOU.Core.QuaternionPoincare.reflX q := fun q => by
      funext i; fin_cases i <;> rfl
    have hRd : R.det = -1 := by
      rw [det_fin_three_apply]
      simp only [hR]
      simp [QOU.Core.QuaternionPoincare.reflX]
    obtain ⟨h5, h6⟩ := hcomp (l := poincareExt QOU.Core.MobiusDivisionRing.matS) (f := R) R.contDiff.contDiffAt h1 (by
      filter_upwards [hopen.mem_nhds hp] with q hq
      rw [Function.comp_apply, hR]
      exact cqEmb.poincareExt_matS (real_pos_isUnit _ (nsq_pos_of_mem (x := q) hq)))
    refine ⟨h5, ?_⟩
    have h3 : poincareExt QOU.Core.MobiusDivisionRing.matS p 2 = (nsq p)⁻¹ * p 2 := by
      rw [show poincareExt QOU.Core.MobiusDivisionRing.matS p = _ from cqEmb.poincareExt_matS (real_pos_isUnit _
        (nsq_pos_of_mem (x := p) hp)), ← Ring.inverse_eq_inv']
      exact QOU.Core.UnitSphereInversion.inversion_apply_two p
    rw [h6, R.fderiv, hRd, (hasFDerivAt_inversion h0).fderiv, det_inversionDeriv h0, h3]
    ring
  · intro c c' hc p hp
    have h : poincareExt (QOU.Core.MobiusDivisionRing.diagonal c c') = diagMap c := cqEmb.poincareExt_diagonal hc
    show ContDiffAt ℝ ∞ (poincareExt _) p ∧ (fderiv ℝ (poincareExt _) p).det * p 2 ^ 3 = poincareExt _ p 2 ^ 3
    let R : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) := ContinuousLinearMap.pi ![(c.re ^ 2 - c.im ^ 2) • ContinuousLinearMap.proj 0 -
      (2 * c.re * c.im) • ContinuousLinearMap.proj 1, (2 * c.re * c.im) • ContinuousLinearMap.proj 0 + (c.re ^ 2 - c.im ^ 2) •
      ContinuousLinearMap.proj 1, (c.re ^ 2 + c.im ^ 2) • ContinuousLinearMap.proj 2]
    have hR : diagMap c = R := by
      funext q; rw [diagMap_apply]
      funext i; fin_cases i <;> rfl
    rw [h]
    refine ⟨hR ▸ R.contDiff.contDiffAt, ?_⟩
    rw [hR, R.fderiv, det_fin_three_apply, ← hR]
    simp only [diagMap_apply]
    simp
    ring

end QOU.HyperbolicVolume.Neumann
