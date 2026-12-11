import QOU.MassTheory.CategoricalMassAtOne
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# `CategoricalMassAtOneReal`, step 1 of 3: `cell_mass_eq`

Split from `QOU.Transcendental.MassTheory.CategoricalMassAtOneReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CategoricalMassAtOneReal.lean`.

Archimedean step: T3 cell_mass_eq
-/

namespace QOU.MassTheory.CategoricalMassAtOne

/-- Dividing the cell energy `2 E₀ log q` by `c_q²` gives `2 m (1 - 1/q) log q`. -/
theorem cell_mass_eq (m q : ℝ) (hq : 1 < q) :
    (2 * (m * (1 / (q - 1)) ^ 2 * (1 - 1 / q)) * Real.log q) / (1 / (q - 1)) ^ 2
      = 2 * m * (1 - 1 / q) * Real.log q := by
  have := cell_mass_eq_of_cut m q (Real.log q) (isUnit_iff_ne_zero.mpr (by linarith))
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using this

end QOU.MassTheory.CategoricalMassAtOne
