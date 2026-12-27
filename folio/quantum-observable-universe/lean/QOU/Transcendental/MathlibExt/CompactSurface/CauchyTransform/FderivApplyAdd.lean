import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Convolution
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm

/-!
# The Cauchy transform on the plane: `fderiv_apply_add`

One step towards `dzbar_cauchy`; see `CauchyTransform.lean`.

Archimedean step: T3 fderiv_apply_add
-/

set_option autoImplicit false
open Complex MeasureTheory Set Filter Topology
open scoped Real

namespace Dolbeault

theorem fderiv_apply_add (G : ℂ → ℂ) (z v : ℂ) :
    fderiv ℝ G z v + I * fderiv ℝ G z (v * I) = 2 * (dzbar G z * (starRingEnd ℂ) v) := by
  rw [rlinear_eq (fderiv ℝ G z) v, rlinear_eq (fderiv ℝ G z) (v * I), dzbar]
  simp only [map_mul, conj_I]
  linear_combination (fderiv ℝ G z 1 - I * fderiv ℝ G z I) / 2 * v * I_sq -
    (fderiv ℝ G z 1 + I * fderiv ℝ G z I) / 2 * (starRingEnd ℂ) v * I_sq

end Dolbeault
