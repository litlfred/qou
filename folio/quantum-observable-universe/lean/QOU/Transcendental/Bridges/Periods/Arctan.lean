import QOU.Core.OddPowerStep
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.Analysis.SpecialFunctions.Complex.Arctan

/-!
# QOU.Transcendental.Bridges.Periods.Arctan — `Real.arctan` names the arctan cut

Owner, 2026-12-04 (Carl, card "Build the tiny-Transcendental layout", and the
family split 20:50Z): `arctan` of an algebraic number is the imaginary part of a
logarithm of an algebraic number, so a **period** (`Bridges/Periods/`), with
harmonic denominators `1/(2k+1)`.

Human statement: for rational `y` with `y² < 1`, `Real.arctan y` is the real
point of the located cut of `Σ_{k<n} (−1)ᵏ y^{2k+1}/(2k+1)`, with error at most
`|y|^{2n+1}/(1 − y²)` after `n` terms (`arctan_eq_value`).

Archimedean step: T2 arctan_eq_value

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.Arctan

open QOU.Core.OddPowerStep QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset

/-- **Bridge.** For rational `y` with `y² < 1`, `Real.arctan y = value (arctanStep y)`. -/
theorem arctan_eq_value (y : ℚ) (hy : y ^ 2 < 1) :
    Real.arctan y = value (arctanStep y hy) := by
  have hy' : ‖(y : ℝ)‖ < 1 := by
    rw [Real.norm_eq_abs, ← sq_lt_one_iff_abs_lt_one]; exact_mod_cast hy
  have hlim := (Real.hasSum_arctan hy').tendsto_sum_nat
  have h3 := tendsto_realise (arctanStep y hy)
  have h4 : (fun n => ((arctanStep y hy).realStage n : ℝ)) =
      fun n => ∑ k ∈ range n, (-1 : ℝ) ^ k * (y : ℝ) ^ (2 * k + 1) / ↑(2 * k + 1) := by
    funext n
    rw [arctanStep, oddStep_realStage]
    push_cast
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [arctanCoeff]
    push_cast
    ring
  rw [h4] at h3
  exact tendsto_nhds_unique hlim h3

end QOU.Transcendental.Bridges.Periods.Arctan
