import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CylinderIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply
import Mathlib.MeasureTheory.Function.Jacobian
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisResidue.AxisSqScale

/-!
# `integral_axisScale`

Archimedean step: T1 integral_axisScale
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function
open QOU.Archimedean.HyperbolicManifoldVolume

theorem integral_axisScale {ε : ℝ} (hε : 0 < ε) (F : (Fin 3 → ℝ) → ℂ) :
    ∫ y, F y = ∫ y, ((ε ^ 2 : ℝ) : ℂ) * F (axisScale ε y) := by
  have hdet : (axisScale ε).det = ε ^ 2 := by
    rw [det_fin_three_apply]
    simp [axisScale_apply]; ring
  have hinj : Injective (axisScale ε) := fun y z h => by
    rw [axisScale_apply, axisScale_apply] at h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    have h2 := congrFun h 2
    simp [hε.ne'] at h0 h1 h2
    funext i; fin_cases i <;> assumption
  have hsurj : axisScale ε '' univ = univ := eq_univ_of_forall fun y => ⟨![y 0, ε⁻¹ * y 1, ε⁻¹ * y 2], trivial, by
    rw [axisScale_apply]; funext i; fin_cases i <;> simp [hε.ne']⟩
  have := integral_image_eq_integral_abs_det_fderiv_smul (μ := volume) MeasurableSet.univ
    (fun x _ => (axisScale ε).hasFDerivAt.hasFDerivWithinAt) hinj.injOn F
  rw [hsurj, setIntegral_univ, setIntegral_univ] at this
  rw [this]
  refine integral_congr_ae (Eventually.of_forall fun y => ?_)
  show |(axisScale ε).det| • F (axisScale ε y) = _
  rw [hdet, abs_of_pos (by positivity), Complex.real_smul]

end QOU.HyperbolicVolume.Neumann
