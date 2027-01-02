import QOU.Transcendental.MathlibExt.MahlerJensen.MahlerMeasureLeMaxOneSumNormCoeff
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLog
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 10 of 12: `mahlerMeasure_le_sum_range_norm_coeff`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mahlerMeasure_le_sum_range_norm_coeff

The name differs from Mathlib's `Polynomial.mahlerMeasure_le_sum_norm_coeff` (new since Lean v4.35), which states the same bound
in another form.
-/


open Real Finset

namespace Polynomial


/-- When the coefficient sum is itself at least one, the `max` drops away. -/
theorem mahlerMeasure_le_sum_range_norm_coeff {p : ℂ[X]}
    (h : 1 ≤ ∑ i ∈ range (p.natDegree + 1), ‖p.coeff i‖) :
    p.mahlerMeasure ≤ ∑ i ∈ range (p.natDegree + 1), ‖p.coeff i‖ :=
  le_trans (mahlerMeasure_le_max_one_sum_norm_coeff p) (max_le h le_rfl)


end Polynomial
