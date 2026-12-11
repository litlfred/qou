import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum
import Mathlib.Analysis.SpecialFunctions.Integrability.Log
import Mathlib.Analysis.SpecialFunctions.Integrals.Log
/-!
# `OrthoschemeBaseIntegral`, step 1 of 12: `measure_sin_eq_zero`

Split from `QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeBaseIntegral.lean`.

Archimedean step: T3 measure_sin_eq_zero
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 1. `Λ` is the primitive of `−log(2 sin)`

T1 gave `Λ' = −log(2 sin t)` pointwise on the OPEN interval `(0,π)`.  Getting the
integral form across the closed interval is not bookkeeping: `Λ'` is unbounded at
both endpoints, so the fundamental theorem is applied in its
`hasDeriv_right_of_le` form (continuity on `[a,b]`, derivative on `(a,b)` only),
and the integrand's integrability has to be established rather than inherited
from continuity. -/

/-- The zero set of `sin` is null — it is contained in the countable set `πℤ`. -/
theorem measure_sin_eq_zero : volume {t : ℝ | Real.sin t = 0} = 0 := by
  have hsub : {t : ℝ | Real.sin t = 0} ⊆ Set.range (fun n : ℤ => (n : ℝ) * π) := by
    intro t ht
    obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.mp ht
    exact ⟨n, hn⟩
  exact measure_mono_null hsub ((Set.countable_range _).measure_zero volume)

end QOU.Archimedean.HyperbolicVolume
