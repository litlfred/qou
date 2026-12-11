import QOU.Transcendental.MassTheory.BondRecurrenceReal.BondRoots

/-!
# QOU.Transcendental.MassTheory.BondRecurrenceReal — `Real.sqrt` Specializations

Instantiates `bond_roots_of_sq` and `even_limit_below_pair_edge_of_sq` from
`QOU/MassTheory/BondRecurrence.lean` with `Real.sqrt`.

The earlier steps of this file are a chain of modules under `BondRecurrenceReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 even_limit_below_pair_edge
-/

namespace QOU.Mass.BondRecurrence

/-- `(0.628 : ℝ) < (√19 − 3) / 2`. -/
theorem even_limit_below_pair_edge : (0.628 : ℝ) < (Real.sqrt 19 - 3) / 2 := by
  have h := even_limit_below_pair_edge_of_sq (Real.sqrt_nonneg 19)
    (Real.sq_sqrt (show (0 : ℝ) ≤ 19 by norm_num))
  norm_num at h ⊢
  linarith

end QOU.Mass.BondRecurrence
