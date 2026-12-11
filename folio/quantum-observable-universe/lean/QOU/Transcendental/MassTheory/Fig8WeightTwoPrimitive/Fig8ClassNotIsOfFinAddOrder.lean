import QOU.Transcendental.MassTheory.Fig8WeightTwoPrimitive.Fig8ClassNsmulNeZero

/-!
# `Fig8WeightTwoPrimitive`, step 2 of 3: `fig8Class_not_isOfFinAddOrder`

Split from `QOU.Transcendental.MassTheory.Fig8WeightTwoPrimitive` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8WeightTwoPrimitive.lean`.

Archimedean step: T1 fig8Class_not_isOfFinAddOrder
-/

namespace QOU.Archimedean.Fig8WeightTwoPrimitive

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmRegulator

/-- **(R1), order half, as a torsion statement.** `2[ζ₆]` has infinite order. -/
theorem fig8Class_not_isOfFinAddOrder : ¬ IsOfFinAddOrder (fig8Class zeta6) := by
  intro h
  exact fig8Class_nsmul_ne_zero (IsOfFinAddOrder.addOrderOf_pos h).ne' (addOrderOf_nsmul_eq_zero _)

end QOU.Archimedean.Fig8WeightTwoPrimitive
