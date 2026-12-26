import QOU.Transcendental.MathlibExt.MahlerJensen.MahlerMeasureEqLeadingCoeffMulProdRoots
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLogEqCircleAverage
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 3 of 12: `mahlerMeasure_C_mul_X_sub_C`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mahlerMeasure_C_mul_X_sub_C
-/


open Real Finset

namespace Polynomial


/-- **`M(qX − a) = max(‖q‖, ‖a‖)`.**

This is the shape the `m = 1` case of Roth's lemma measures a rational `a/q` against, and
the bean recorded it as absent.  It is the Jensen form at a single root: `qX − a` is
`C q * (X − C (a/q))`, so its measure is `‖q‖ · max(1, ‖a‖/‖q‖) = max(‖q‖, ‖a‖)`. -/
theorem mahlerMeasure_C_mul_X_sub_C {q a : ℂ} (hq : q ≠ 0) :
    (C q * X - C a : ℂ[X]).mahlerMeasure = max ‖q‖ ‖a‖ := by
  have hfac : (C q * X - C a : ℂ[X]) = C q * (X - C (a / q)) := by
    rw [mul_sub, ← C_mul, mul_div_cancel₀ _ hq]
  have hqn : (0 : ℝ) < ‖q‖ := norm_pos_iff.mpr hq
  rw [hfac, mahlerMeasure_mul, mahlerMeasure_const, mahlerMeasure_X_sub_C, norm_div,
    mul_max_of_nonneg _ _ (le_of_lt hqn), mul_one, mul_div_cancel₀ _ (ne_of_gt hqn)]


end Polynomial
