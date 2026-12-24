import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.RingTheory.PowerSeries.Basic
import QOU.Core.BondLengthSumTail

/-!
# The sum over all γγ bond lengths: why it needs a weight, and its tail: the archimedean step

The algebraic part of this module lives in `QOU.Core.BondLengthSumTail` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters once: the tail $\sum_{n > L_0} a^n$ of a geometric series with $\|a\| < 1$ is bounded by $\|a\|^{L_0+1}/(1 - \|a\|)$. The finite partial sums and their algebra live in Core.

Archimedean step: T2 norm_tail_le
-/

namespace QOU.MassTheory.BondLengthSumTail

open PowerSeries

section Generic

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

end Generic

section Archimedean

/-- Geometric tail bound below the radius, in any complete normed ring. -/
theorem norm_tail_le {A : Type*} [NormedRing A] [CompleteSpace A] (a : A) (ha : ‖a‖ < 1)
    (L₀ : ℕ) : ‖∑' n, a ^ (n + (L₀ + 1))‖ ≤ ‖a‖ ^ (L₀ + 1) / (1 - ‖a‖) := by
  have h0 : 0 ≤ ‖a‖ := norm_nonneg a
  have hg : Summable fun n : ℕ => ‖a‖ ^ (L₀ + 1) * ‖a‖ ^ n :=
    (summable_geometric_of_lt_one h0 ha).mul_left _
  have hle : ∀ n : ℕ, ‖a ^ (n + (L₀ + 1))‖ ≤ ‖a‖ ^ (L₀ + 1) * ‖a‖ ^ n := by
    intro n
    calc ‖a ^ (n + (L₀ + 1))‖ ≤ ‖a‖ ^ (n + (L₀ + 1)) := norm_pow_le' a (by omega)
      _ = ‖a‖ ^ (L₀ + 1) * ‖a‖ ^ n := by rw [pow_add, mul_comm]
  have hn : Summable fun n : ℕ => ‖a ^ (n + (L₀ + 1))‖ :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hle hg
  calc ‖∑' n, a ^ (n + (L₀ + 1))‖ ≤ ∑' n, ‖a ^ (n + (L₀ + 1))‖ := norm_tsum_le_tsum_norm hn
    _ ≤ ∑' n, ‖a‖ ^ (L₀ + 1) * ‖a‖ ^ n := Summable.tsum_le_tsum hle hn hg
    _ = ‖a‖ ^ (L₀ + 1) * (1 - ‖a‖)⁻¹ := by rw [tsum_mul_left, tsum_geometric_of_lt_one h0 ha]
    _ = ‖a‖ ^ (L₀ + 1) / (1 - ‖a‖) := by rw [div_eq_mul_inv]

end Archimedean

end QOU.MassTheory.BondLengthSumTail
