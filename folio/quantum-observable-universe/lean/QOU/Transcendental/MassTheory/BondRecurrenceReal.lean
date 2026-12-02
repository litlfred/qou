import QOU.MassTheory.BondRecurrence
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# QOU.Transcendental.MassTheory.BondRecurrenceReal — `Real.sqrt` Specializations

Instantiates `bond_roots_of_sq` and `even_limit_below_pair_edge_of_sq` from
`QOU/MassTheory/BondRecurrence.lean` with `Real.sqrt`.
-/

namespace QOU.Mass.BondRecurrence

/-- The non-unit roots `μ = (−(2+x) − √(x(x+4)))/2`, `ν = (−(2+x) + √(x(x+4)))/2` over `ℝ`. -/
theorem bond_roots {x : ℝ} (hx : 0 < x) :
    let r := Real.sqrt (x * (x + 4))
    let μ := (-(2 + x) - r) / 2
    let ν := (-(2 + x) + r) / 2
    μ ^ 2 + (2 + x) * μ + 1 = 0 ∧ ν ^ 2 + (2 + x) * ν + 1 = 0 ∧ μ * ν = 1 ∧
      μ < -1 ∧ -1 < ν ∧ ν < 0 :=
  bond_roots_of_sq hx (Real.sqrt_nonneg _) (Real.sq_sqrt (by positivity))

/-- `(0.628 : ℝ) < (√19 − 3) / 2`. -/
theorem even_limit_below_pair_edge : (0.628 : ℝ) < (Real.sqrt 19 - 3) / 2 := by
  simpa [show (0.628 : ℝ) = 628 / 1000 by norm_num] using
    even_limit_below_pair_edge_of_sq (Real.sqrt_nonneg 19)
      (Real.sq_sqrt (show (0 : ℝ) ≤ 19 by norm_num))

end QOU.Mass.BondRecurrence
