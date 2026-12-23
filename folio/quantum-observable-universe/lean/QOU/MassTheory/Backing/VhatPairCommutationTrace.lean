import Mathlib.Algebra.Algebra.Basic

/-!
# Backing for `lem:vhat-pair-commutation-trace`

The traced volumes `V̂_i = z·a_i + b_i` lie in a commutative coefficient ring
`R` (in the paper `ℤ[q^{±1/2}, z]`), so any two commute. For an `R`-algebra `H`
with an `R`-linear trace `tr : H →ₗ[R] R` normalised by `tr 1 = 1`, the scalar
`V̂_i V̂_j`, viewed as `(V̂_i V̂_j) • 1 ∈ H`, has trace `V̂_i V̂_j`, and the
traces of the two orders agree.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/vhat-pair-commutation-trace.md
-/

namespace QOU.MassTheory.Backing.VhatPairCommutationTrace

variable {R H : Type*} [CommRing R] [Ring H] [Algebra R H]

/-- **`lem:vhat-pair-commutation-trace`.** For traced volumes
`V̂_i = z a_i + b_i`, `V̂_j = z a_j + b_j` in a commutative ring `R` and any
`R`-linear trace `tr` on an `R`-algebra with `tr 1 = 1`:
`V̂_i V̂_j = V̂_j V̂_i` and `tr((V̂_i V̂_j)·1) = V̂_i V̂_j = tr((V̂_j V̂_i)·1)`. -/
theorem vhat_pair_commutation_trace (tr : H →ₗ[R] R) (htr1 : tr 1 = 1)
    (z a_i b_i a_j b_j : R) :
    let Vi := z * a_i + b_i
    let Vj := z * a_j + b_j
    Vi * Vj = Vj * Vi ∧
      tr ((Vi * Vj) • (1 : H)) = Vi * Vj ∧
      tr ((Vi * Vj) • (1 : H)) = tr ((Vj * Vi) • (1 : H)) := by
  intro Vi Vj
  have hc : Vi * Vj = Vj * Vi := mul_comm Vi Vj
  refine ⟨hc, ?_, ?_⟩
  · rw [map_smul, htr1, smul_eq_mul, mul_one]
  · rw [hc]

end QOU.MassTheory.Backing.VhatPairCommutationTrace
