import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseConvergence.HasseZetaIdentity
import MathlibExt.HasseDividedPower
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.MeasureTheory.Function.JacobianOneDim

/-!
# `HasseFractionalDividedPower`, step 1 of 8: `dividedPower_natCast`

Split from `QOU.Transcendental.Zeta.HasseFractionalDividedPower` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HasseFractionalDividedPower.lean`.

Archimedean step: T1 dividedPower_natCast
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower

open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

/-- The divided power of complex index `γ_a(x) = x^a/Γ(a+1)`. -/
noncomputable def dividedPower (a : ℂ) (x : ℝ) : ℂ := (x : ℂ) ^ a / Gamma (a + 1)

/-- At natural index the divided power is `x^m/m!`. -/
theorem dividedPower_natCast (m : ℕ) (x : ℝ) :
    dividedPower m x = (x : ℂ) ^ m / (m.factorial : ℂ) := by
  rw [dividedPower, cpow_natCast, Gamma_nat_eq_factorial]

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
