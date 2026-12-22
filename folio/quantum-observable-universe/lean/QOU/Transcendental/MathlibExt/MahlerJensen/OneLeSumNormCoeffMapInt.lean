import QOU.Transcendental.MathlibExt.MahlerJensen.MahlerMeasureLeSumNormCoeff
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLogEqCircleAverage
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 11 of 12: `one_le_sum_norm_coeff_map_int`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 one_le_sum_norm_coeff_map_int
-/


open Real Finset

namespace Polynomial


/-- A non-zero integer polynomial has coefficient sum at least one: its leading coefficient
is a non-zero integer, hence of absolute value at least one, and every other term of the sum
is non-negative. -/
theorem one_le_sum_norm_coeff_map_int {q : ℤ[X]} (hq : q ≠ 0) :
    1 ≤ ∑ i ∈ range ((q.map (Int.castRingHom ℂ)).natDegree + 1),
      ‖(q.map (Int.castRingHom ℂ)).coeff i‖ := by
  have hinj : Function.Injective (Int.castRingHom ℂ) := fun a b h => by simpa using h
  have hdeg : (q.map (Int.castRingHom ℂ)).natDegree = q.natDegree :=
    natDegree_map_eq_of_injective hinj q
  have hmem : q.natDegree ∈ range ((q.map (Int.castRingHom ℂ)).natDegree + 1) := by
    rw [hdeg]; exact self_mem_range_succ _
  have hlead : (1 : ℝ) ≤ ‖(q.map (Int.castRingHom ℂ)).coeff q.natDegree‖ := by
    rw [coeff_map]
    have : q.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hq
    have h1 : (1 : ℤ) ≤ |q.leadingCoeff| := Int.one_le_abs (by omega)
    simpa [Int.cast_abs] using (by exact_mod_cast h1 : (1 : ℝ) ≤ |(q.leadingCoeff : ℝ)|)
  refine le_trans hlead (Finset.single_le_sum (f := fun i =>
    ‖(q.map (Int.castRingHom ℂ)).coeff i‖) (fun i _ => norm_nonneg _) hmem)


end Polynomial
