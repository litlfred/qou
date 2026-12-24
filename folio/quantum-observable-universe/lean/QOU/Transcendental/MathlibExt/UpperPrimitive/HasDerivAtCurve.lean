import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Mul

/-!
# The derivative of `conj u · v` along a curve

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 hasDerivAt_curve
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- The derivative of `conj u · v` along a curve. -/
theorem hasDerivAt_curve {u v : ℂ → ℂ} {γ : ℝ → ℂ} {γ' u' v' : ℂ} {s : ℝ}
    (hγ : HasDerivAt γ γ' s) (hu : HasDerivAt u u' (γ s)) (hv : HasDerivAt v v' (γ s)) :
    HasDerivAt (fun s => conj (u (γ s)) * v (γ s))
      (conj (u' * γ') * v (γ s) + conj (u (γ s)) * (v' * γ')) s :=
  (conjCLE.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt s (hu.comp s hγ)).mul (hv.comp s hγ)

end UpperPrimitive
