import CompactQuantumMetrics.OqSU2HaarDiagonal

/-!
# Quantum dimension as the sum of K-weights (SU(2), H2)

For the spin-`n/2` block the `K`-weights are `q^(n-2i)`, `i = 0..n`.  Their sum is the
quantum dimension `[n+1]_q = q^(-n) S_n` where `S_n = qSqNum q n = 1 + q² + … + q^(2n)`:
`q^n · Σ_i q^(n-2i) = S_n`.  Pure algebra over any commutative ring, `q` a unit.
-/

namespace QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- Sum of the `K`-weights `q^(n-2i)` of the spin-`n/2` block. -/
def kWeightSum (n : ℕ) : R := ∑ i ∈ Finset.range (n + 1), (((q ^ ((n : ℤ) - 2 * i) : Rˣ)) : R)

theorem q_pow_mul_kWeightSum (n : ℕ) : (q : R) ^ n * kWeightSum q n = qSqNum q n := by
  unfold kWeightSum qSqNum
  rw [Finset.mul_sum, ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' : i < n + 1 := Finset.mem_range.mp hi
  have hle : i ≤ n := by omega
  have e : n + 1 - 1 - i = n - i := by omega
  rw [e]
  have h : (q : R) ^ n * (((q ^ ((n : ℤ) - 2 * (n - i : ℕ)) : Rˣ)) : R) = (q : R) ^ (2 * i) := by
    have hz : ((n : ℤ) - 2 * ((n - i : ℕ) : ℤ)) = 2 * (i : ℤ) - n := by
      push_cast [Nat.cast_sub hle]; ring
    rw [hz]
    have : (q : R) ^ n * (((q ^ (2 * (i : ℤ) - n) : Rˣ)) : R) = (((q ^ (n : ℤ) * q ^ (2 * (i : ℤ) - n) : Rˣ)) : R) := by
      simp
    rw [this, ← zpow_add]
    have h2 : (n : ℤ) + (2 * (i : ℤ) - n) = ((2 * i : ℕ) : ℤ) := by push_cast; ring
    rw [h2, zpow_natCast]
    simp
  exact h

end QOU.AlgebraicSubstrate.OqSU2
#print axioms QOU.AlgebraicSubstrate.OqSU2.q_pow_mul_kWeightSum
