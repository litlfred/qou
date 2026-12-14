import QOU.MassTheory.BondRecurrence
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `BondRecurrenceReal`, step 1 of 2: `bond_roots`

Split from `QOU.Transcendental.MassTheory.BondRecurrenceReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BondRecurrenceReal.lean`.

Archimedean step: T3 bond_roots
-/

namespace QOU.Mass.BondRecurrence

/-- The non-unit roots `μ = (−(2+x) − √(x(x+4)))/2`, `ν = (−(2+x) + √(x(x+4)))/2` over `ℝ`. -/
theorem bond_roots {x : ℝ} (hx : 0 < x) :
    let r := Real.sqrt (x * (x + 4))
    let μ := (-(2 + x) - r) / 2
    let ν := (-(2 + x) + r) / 2
    μ ^ 2 + (2 + x) * μ + 1 = 0 ∧ ν ^ 2 + (2 + x) * ν + 1 = 0 ∧ μ * ν = 1 ∧
      μ < -1 ∧ -1 < ν ∧ ν < 0 :=
  bond_roots_of_sq hx (Real.sqrt_nonneg _) (Real.sq_sqrt (by positivity)) (by ring) (by ring)

end QOU.Mass.BondRecurrence
