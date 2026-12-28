import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisResidue
import QOU.Transcendental.HyperbolicVolume.Neumann.DivMulComp
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleChart.NormSingleOne

/-!
# `div_ofReal_mul`

The divergence of the product of a function and a field.

Archimedean step: T1 div_ofReal_mul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

/-- The divergence of the product of a function and a field. -/
theorem div_ofReal_mul {G : (Fin 3 → ℝ) → ℝ} {V : (Fin 3 → ℝ) → Fin 3 → ℂ} {y : Fin 3 → ℝ} (hG : DifferentiableAt ℝ G y)
    (hV : ∀ i, DifferentiableAt ℝ (fun q => V q i) y) : div (fun q i => (G q : ℂ) * V q i) y = (G y : ℂ) * div V y +
      ∑ j, (fderiv ℝ G y (Pi.single j 1) : ℂ) * V y j := by
  have h1 : ∀ i, fderiv ℝ (fun q => (G q : ℂ) * V q i) y (Pi.single i 1) = (G y : ℂ) * fderiv ℝ (fun q => V q i) y (Pi.single i 1) +
      (fderiv ℝ G y (Pi.single i 1) : ℂ) * V y i := fun i => by
    have h3 : HasFDerivAt (fun q => (G q : ℂ)) (Complex.ofRealCLM.comp (fderiv ℝ G y)) y := Complex.ofRealCLM.hasFDerivAt.comp y hG.hasFDerivAt
    rw [show fderiv ℝ (fun q => (G q : ℂ) * V q i) y = _ from (h3.mul (hV i).hasFDerivAt).fderiv]
    simp [mul_comm]
  simp only [div, h1, Finset.sum_add_distrib, Finset.mul_sum]

end QOU.HyperbolicVolume.Neumann
