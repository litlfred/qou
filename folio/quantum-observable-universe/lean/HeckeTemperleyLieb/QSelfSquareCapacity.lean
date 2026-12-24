import HeckeTemperleyLieb.QPartitionCombinatorics

/-!
# QOU.MathlibExt.QSelfSquareCapacity — the q-deformed shell-capacity identity

The **self-square identity** for the q-bracket:

  `[n]_q² = Σ_{ℓ=0}^{n-1} [2ℓ+1]_q`.

At `q = 1` this is the classical `n² = Σ_{ℓ<n} (2ℓ+1)` — the arithmetic
behind the `2n² = Σ_{ℓ<n} 2(2ℓ+1)` electron-shell capacity (Gap 1 of the
periodic-table derivation; content
`predicted-spectra/shell-eigenvalue-properties.md`, where each sub-shell `ℓ`
contributes `2(2ℓ+1)` and the shell sums to `2n²`).  Here it is the genuine
**q-deformed** identity over `[m]_q = (q^m − q^{-m})/(q − q⁻¹)`.

The proof is the telescoping of the one-line difference identity
`[k+1]_q² − [k]_q² = [2k+1]_q`, which itself reduces to `(q·q⁻¹ − 1)(a−b)² = 0`
(needs only `q` invertible).

Sorry-free, over any commutative ring in which `q` and `q − q⁻¹` are units.

Refs:
- [macdonald1995] Symmetric Functions and Hall Polynomials, I.3
- [leitner2026] predicted-spectra/shell-eigenvalue-properties (the 2n² capacity)
-/

namespace QOU.MathlibExt.QPartitionCombinatorics

open Finset

variable {R : Type*} [CommRing R]

/-- **One-line difference identity**: `[k+1]_q² − [k]_q² = [2k+1]_q`, when `q` and `q − q⁻¹`
are units. With `A = q^k` and `B = q^{-k}` the left side is
`((Aq − Bq⁻¹)² − (A − B)²)/(q − q⁻¹)²`, whose numerator is `(A²q − B²q⁻¹)(q − q⁻¹)`. -/
theorem qBracket_succ_sq_sub (q : R) (hq : IsUnit q) (hd : IsUnit (q - Ring.inverse q))
    (k : ℕ) : qBracket q (k + 1) ^ 2 - qBracket q k ^ 2 = qBracket q (2 * k + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have d := Ring.mul_inverse_cancel _ hd
  simp only [qBracket_eq_inverse]
  rw [show q ^ (2 * k + 1) = (q ^ k) ^ 2 * q by ring,
    show Ring.inverse q ^ (2 * k + 1) = (Ring.inverse q ^ k) ^ 2 * Ring.inverse q by ring,
    pow_succ, pow_succ]
  generalize Ring.inverse (q - Ring.inverse q) = u at *
  generalize Ring.inverse q = r at *
  linear_combination ((q ^ k) ^ 2 * q - (r ^ k) ^ 2 * r) * u * d
    + (q ^ k - r ^ k) ^ 2 * u ^ 2 * e

/-- **The q-deformed shell-capacity self-square identity**:

      `[n]_q² = Σ_{ℓ=0}^{n-1} [2ℓ+1]_q`.

    The q-analog of `n² = Σ_{ℓ<n}(2ℓ+1)` — the arithmetic core of the `2n²`
    electron-shell capacity (each `ℓ` sub-shell contributing `2(2ℓ+1)`). -/
theorem qBracket_sq_eq_sum_odd (q : R) (hq : IsUnit q) (hd : IsUnit (q - Ring.inverse q))
    (n : ℕ) : (∑ l ∈ range n, qBracket q (2 * l + 1)) = qBracket q n ^ 2 := by
  induction n with
  | zero => simp
  | succ k ih => rw [sum_range_succ, ih, ← qBracket_succ_sq_sub q hq hd k]; ring

end QOU.MathlibExt.QPartitionCombinatorics
