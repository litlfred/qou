import QOU.Transcendental.MathlibExt.MahlerJensen.NormCoeffLeTwoPowMulMahlerMeasure
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLogEqCircleAverage
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 8 of 12: `norm_eval_le_sum_norm_coeff`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_eval_le_sum_norm_coeff
-/


open Real Finset

namespace Polynomial


/-! ### A coefficient bound

The direction that turns a Mahler bound into a bound on coefficients.  See the ⚠ in the
module header: this is *not* Landau's inequality, only a cruder cousin of it. -/

/-- On the unit circle a polynomial is bounded by the sum of the norms of its
coefficients. -/
theorem norm_eval_le_sum_norm_coeff {p : ℂ[X]} {z : ℂ} (hz : ‖z‖ = 1) :
    ‖p.eval z‖ ≤ ∑ i ∈ range (p.natDegree + 1), ‖p.coeff i‖ := by
  rw [eval_eq_sum_range]
  refine le_trans (norm_sum_le _ _) (le_of_eq (Finset.sum_congr rfl fun i _ => ?_))
  rw [norm_mul, norm_pow, hz, one_pow, mul_one]


end Polynomial
