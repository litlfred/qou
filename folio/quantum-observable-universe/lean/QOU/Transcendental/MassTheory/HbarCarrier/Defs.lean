/-
# Definitions: hbar reading, class, model log-masses

Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md` and
`docs/audits/2026-12-06-hbar-derivative-reading-conditional.md`. No measured value enters;
nothing is wired.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

namespace QOU.Transcendental.MassTheory.HbarCarrier


/-- The ħ-derivative reading of a log-mass function `L`: `-L'(ħ)`. -/
noncomputable def hbarReading (L : ℝ → ℝ) (h : ℝ) : ℝ := -deriv L h

/-- **Conditional conjecture class (no instance for a physical family).** The ħ-derivative
reading of the log-mass `L` at `ħ` is `V/ħ²`. -/
class HbarDerivativeCarrier (L : ℝ → ℝ) (V h : ℝ) : Prop where
  differentiable : DifferentiableAt ℝ L h
  carrier : hbarReading L h = V / h ^ 2

/-- The prefactor-stripped model log-mass `V/ħ + c`. -/
noncomputable def normLog (V c : ℝ) (h : ℝ) : ℝ := V / h + c

/-- The log-mass with the Kashaev prefactor `(3/2)·log N = -(3/2)·log ħ + const`. -/
noncomputable def withPrefactor (V c : ℝ) (h : ℝ) : ℝ := V / h - 3 / 2 * Real.log h + c

end QOU.Transcendental.MassTheory.HbarCarrier
