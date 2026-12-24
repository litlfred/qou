import QOU.Transcendental.Bridges.Periods.Arctan

/-!
# QOU.Transcendental.Bridges.Periods.Pi — `Real.pi` names Euler's arctan cut

Owner, 2026-12-04 (Carl, card "Build the tiny-Transcendental layout", and the
family split 20:50Z): `π` is the basic **period** (`Bridges/Periods/`).

Human statement: `π = 4(arctan ½ + arctan ⅓)` (Euler), so `π` is the real point
of the located cut of the single `X`-adic odd tower
`Σ_{k<n} 4(−1)ᵏ((½)^{2k+1} + (⅓)^{2k+1})/(2k+1)`, with error at most
`8·(½)^{2n+1}/(3/4)` after `n` terms (`pi_eq_value`). The tower is
`QOU.Core.OddPowerStep.piStep`; Euler's identity is the one Mathlib fact used
besides the arctan bridge (`Real.arctan_add`, `Real.arctan_one`).

Archimedean step: T2 pi_eq_value

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.Pi

open QOU.Core.OddPowerStep QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset

/-- Euler: `π = 4 (arctan ½ + arctan ⅓)`. -/
theorem pi_eq_four_arctan : Real.pi = 4 * (Real.arctan (1 / 2) + Real.arctan (1 / 3)) := by
  rw [Real.arctan_add (by norm_num)]
  norm_num [Real.arctan_one]
  ring

/-- **Bridge.** `Real.pi = value piStep`. -/
theorem pi_eq_value : Real.pi = value piStep := by
  have ha := (Real.hasSum_arctan (x := 1 / 2) (by norm_num)).tendsto_sum_nat
  have hb := (Real.hasSum_arctan (x := 1 / 3) (by norm_num)).tendsto_sum_nat
  have hlim := ((ha.add hb).const_mul 4)
  rw [← pi_eq_four_arctan] at hlim
  have h3 := tendsto_realise piStep
  have h4 : (fun n => (piStep.realStage n : ℝ)) = fun n =>
      4 * (∑ k ∈ range n, (-1 : ℝ) ^ k * (1 / 2) ^ (2 * k + 1) / ↑(2 * k + 1)
        + ∑ k ∈ range n, (-1 : ℝ) ^ k * (1 / 3) ^ (2 * k + 1) / ↑(2 * k + 1)) := by
    funext n
    rw [piStep_realStage, ← Finset.sum_add_distrib, Finset.mul_sum]
    push_cast
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [arctanCoeff]
    push_cast
    ring
  rw [h4] at h3
  exact tendsto_nhds_unique hlim h3

end QOU.Transcendental.Bridges.Periods.Pi
