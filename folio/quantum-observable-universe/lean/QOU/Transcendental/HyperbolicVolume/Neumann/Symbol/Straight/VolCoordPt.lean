import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousCoordPt
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.MeasurableHypDensity
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex

/-!
# The hyperbolic volume in real coordinates

Archimedean step: T3 map_coordPt_vol
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.FluidDynamics QOU.HyperbolicVolume QOU.Archimedean.HyperbolicVolume

/-- **The two hyperbolic volumes agree** under the change of coordinates. -/
theorem map_coordPt_vol : MeasurableEmbedding coordPt ∧ Measure.map coordPt H3.vol = hypVolume.restrict upperHalfSpace := by
  let E : (Fin 3 → ℝ) ≃ᵐ ℂ × ℝ := (MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) 2).trans
    (MeasurableEquiv.prodComm.trans (Complex.measurableEquivPi.symm.prodCongr (MeasurableEquiv.refl ℝ)))
  have hE : MeasurePreserving E volume (volume.prod volume) :=
    ((Complex.volume_preserving_equiv_pi.symm _).prod (MeasurePreserving.id volume)).comp (Measure.measurePreserving_swap.comp (volume_preserving_piFinSuccAbove (fun _ : Fin 3 => ℝ) 2))
  have hEp : ∀ p : Fin 3 → ℝ, E p = (⟨p 0, p 1⟩, p 2) := fun p => by
    refine Prod.ext ?_ rfl
    show Complex.measurableEquivPi.symm (fun i => p ((2 : Fin 3).succAbove i)) = _
    rw [Complex.measurableEquivPi_symm_apply]
    exact Complex.ext (by simp) (by simp; rfl)
  have hco : ∀ y : H3, E (coordPt y) = H3.coords y := fun y => (hEp _).trans rfl
  have hcoord := H3.isOpenEmbedding_coords.measurableEmbedding
  have hemb : MeasurableEmbedding coordPt := by
    have : coordPt = E.symm ∘ H3.coords := funext fun y => (E.symm_apply_eq.2 (hco y).symm).symm
    rw [this]; exact E.symm.measurableEmbedding.comp hcoord
  refine ⟨hemb, Measure.ext fun A hA => ?_⟩
  have hUm : MeasurableSet upperHalfSpace := (isOpen_lt continuous_const (continuous_apply 2)).measurableSet
  have e : H3.coords '' (coordPt ⁻¹' A) = E.symm ⁻¹' (A ∩ upperHalfSpace) := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      show E.symm (H3.coords y) ∈ A ∩ upperHalfSpace
      rw [← hco, E.symm_apply_apply]; exact ⟨hy, coordPt_mem y⟩
    · rintro ⟨h1, h2⟩
      obtain ⟨y, hy⟩ := exists_coordPt h2
      exact ⟨y, by show coordPt y ∈ A; rw [hy]; exact h1, by rw [← hco, hy, E.apply_symm_apply]⟩
  have hd : Measurable fun x : ℂ × ℝ => ENNReal.ofReal ((x.2 ^ 3)⁻¹) := by fun_prop
  rw [Measure.map_apply hemb.measurable hA, Measure.restrict_apply hA, H3.vol, hcoord.comap_apply, e, H3.coordVol,
    withDensity_apply _ (E.symm.measurable (hA.inter hUm)), hypVolume, withDensity_apply _ (hA.inter hUm),
    ← hE.setLIntegral_comp_preimage (E.symm.measurable (hA.inter hUm)) hd]
  rw [show E ⁻¹' (E.symm ⁻¹' (A ∩ upperHalfSpace)) = A ∩ upperHalfSpace by ext p; simp]
  exact lintegral_congr fun p => by rw [hEp, hypDensity, one_div]

end QOU.HyperbolicVolume.Neumann
