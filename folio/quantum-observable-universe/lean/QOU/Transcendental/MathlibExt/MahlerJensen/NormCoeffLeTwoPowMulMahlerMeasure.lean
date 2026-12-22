import QOU.Transcendental.MathlibExt.MahlerJensen.NormCoeffLeChooseMulMahlerMeasure
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLogEqCircleAverage
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 7 of 12: `norm_coeff_le_two_pow_mul_mahlerMeasure`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_coeff_le_two_pow_mul_mahlerMeasure
-/


open Real Finset

namespace Polynomial


/-- **The reverse bridge:** `H(p) ≤ 2^{deg p} · M(p)`, one coefficient at a time.

Since `H(p)` is the supremum of `‖coeff k p‖` over `k`, this *is* the height bound; stating it
per coefficient avoids having to fix a definition of `H` and is the form Gelfond consumes.

No hypothesis on `k`: above the degree the coefficient is zero and the bound is free. -/
theorem norm_coeff_le_two_pow_mul_mahlerMeasure (p : ℂ[X]) (k : ℕ) :
    ‖p.coeff k‖ ≤ 2 ^ p.natDegree * p.mahlerMeasure := by
  rcases le_or_gt k p.natDegree with hk | hk
  · refine le_trans (norm_coeff_le_choose_mul_mahlerMeasure hk) ?_
    refine mul_le_mul_of_nonneg_right ?_ (mahlerMeasure_nonneg p)
    exact_mod_cast Nat.choose_le_two_pow p.natDegree (p.natDegree - k)
  · rw [coeff_eq_zero_of_natDegree_lt hk, norm_zero]
    exact mul_nonneg (by positivity) (mahlerMeasure_nonneg p)


end Polynomial
