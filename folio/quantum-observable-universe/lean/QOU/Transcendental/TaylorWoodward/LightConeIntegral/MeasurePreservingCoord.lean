/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.LightConeForm
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.MeasureTheory.Integral.Gamma
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex

set_option autoImplicit false

/-!
# Integration over a cone in the light cone

On `ℝ⁴` with the form `v₀ v₁ - v₂² - v₃²`, the integral of `exp (-form)` over a cone inside the positive light
cone is the integral of `t⁻³` over the points `(z, t)` of the upper half-space whose halfRay `(1, |z|² + t², z)` lies
in the cone (`lintegral_cone`).
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

/-- the coordinates `(v₀, v₁, v₂ + i v₃)` -/
def coord (v : Fin 4 → ℝ) : ℝ × ℝ × ℂ := (v 0, v 1, ⟨v 2, v 3⟩)

theorem measurePreserving_coord : MeasureTheory.MeasurePreserving coord := by
  have a := volume_preserving_piFinSuccAbove (fun _ : Fin 4 => ℝ) 0
  have b := (MeasurePreserving.id (volume : Measure ℝ)).prod (volume_preserving_piFinSuccAbove (fun _ : Fin 3 => ℝ) 0)
  have c := (MeasurePreserving.id (volume : Measure ℝ)).prod
    ((MeasurePreserving.id (volume : Measure ℝ)).prod (Complex.volume_preserving_equiv_pi.symm _))
  have e : coord = (Prod.map id (Prod.map id Complex.measurableEquivPi.symm) ∘ Prod.map id (MeasurableEquiv.piFinSuccAbove (fun _ => ℝ) 0)) ∘
      MeasurableEquiv.piFinSuccAbove (fun _ => ℝ) 0 := by
    funext v
    refine Prod.ext rfl (Prod.ext rfl (Complex.ext ?_ ?_))
    · simp [coord, Complex.measurableEquivPi_symm_apply, Fin.tail]
    · simp [coord, Complex.measurableEquivPi_symm_apply, Fin.tail]
  rw [e]
  exact (c.comp b).comp a

end MathlibExt.LightCone
