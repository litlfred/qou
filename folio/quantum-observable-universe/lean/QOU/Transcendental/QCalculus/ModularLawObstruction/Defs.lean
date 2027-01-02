import Mathlib.Analysis.SpecialFunctions.Complex.Log
import MathlibExt.ModularLaw

/-!
# The nome
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

/-- The nome `q = exp(2πiτ)`. -/
noncomputable def nome (τ : ℂ) : ℂ := exp (2 * Real.pi * I * τ)

/-- The nome as a unit. -/
noncomputable def nomeUnit (τ : ℂ) : ℂˣ := Units.mk0 (nome τ) (exp_ne_zero _)

end QOU.Transcendental.QCalculus.ModularLaw
