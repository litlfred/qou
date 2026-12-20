import QOU.Transcendental.MathlibExt.MahlerJensen
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLogEqCircleAverage
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 2 of 12: `mahlerMeasure_eq_leadingCoeff_mul_prod_roots`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mahlerMeasure_eq_leadingCoeff_mul_prod_roots
-/


open Real Finset

namespace Polynomial


/-! ### The Jensen form -/

/-- **The Jensen form of the Mahler measure:** `M(P) = ‖lead P‖ · ∏ max(1, ‖root‖)`, the
product running over the roots of `P` with multiplicity.

Assembly rather than analysis, exactly as predicted: `mahlerMeasure_X_sub_C` for a single
factor, Mathlib's `prod_mahlerMeasure_eq_mahlerMeasure_prod` for the product, and the
factorization `C (lead P) * ∏ (X − aᵢ) = P` which holds over `ℂ` because it is algebraically
closed.

No `P ≠ 0` hypothesis is needed: at `P = 0` the left side is `0` by definition and the right
side is `‖0‖ * 1 = 0`, since `(0 : ℂ[X]).roots` is the empty multiset. -/
theorem mahlerMeasure_eq_leadingCoeff_mul_prod_roots (p : ℂ[X]) :
    p.mahlerMeasure = ‖p.leadingCoeff‖ * (p.roots.map (fun a => max 1 ‖a‖)).prod := by
  have hroots : Multiset.card p.roots = p.natDegree :=
    splits_iff_card_roots.mp (IsAlgClosed.splits_codomain p)
  have hmap : (p.roots.map (fun a => (X - C a : ℂ[X]))).map (fun q => q.mahlerMeasure)
      = p.roots.map (fun a => max 1 ‖a‖) := by
    rw [Multiset.map_map]
    exact Multiset.map_congr rfl (fun a _ => mahlerMeasure_X_sub_C a)
  conv_lhs => rw [← C_leadingCoeff_mul_prod_multiset_X_sub_C hroots]
  rw [mahlerMeasure_mul, mahlerMeasure_const, prod_mahlerMeasure_eq_mahlerMeasure_prod, hmap]


end Polynomial
