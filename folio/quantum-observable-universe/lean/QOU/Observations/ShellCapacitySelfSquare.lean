import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Molecular.ShellCapacitySelfSquare — orbital shell capacity `2n²` as a self-square

Formalises the **capacity** leg of the electron-shell program: principal shell
`n` holds `2n²` electrons, and this count is the *self-square* of the angular
`q`-dimension evaluated at `q = 1`,

  `2 n² = 2 [n]_q² |_{q=1}`,   `[n]_q² = ∑_{ℓ=0}^{n-1} [2ℓ+1]_q`  (q-Clebsch–Gordan).

At `q = 1` the angular `q`-dimension `[2ℓ+1]_q` degenerates to the classical
sub-shell multiplicity `2ℓ+1`, so the categorical self-square reduces to the
elementary identity `∑_{ℓ<n} (2ℓ+1) = n²` (sum of the first `n` odd numbers),
doubled by the spin factor `2`.  The full `q`-deformed self-square
(`[n]_q = U_{n-1}((q+q⁻¹)/2)`, the bar-even Chebyshev evaluation) is verified
symbolically in `computations/shell_capacity_chebyshev_bridge.py`; the present
file proves, sorry-free, the `q = 1` integer specialisation on which the
periodic-table shell capacities `[2, 8, 18, 32]` rest.

**No second `SU(2)`.** The `SO(4) = SU(2) × SU(2)` `(j,j)` "doubling" is here the
self-fusion `V ⊗ V` of *one* angular object — the second factor a copy of the
first, tied by the coproduct — vindicating the owner's "we don't need a second
`SU(2)`".

This is the **derived** leg of the program (audit
`docs/audits/2026-06-20-electron-shell-program-synthesis.md` §1).  The *ordering*
(Aufbau / Madelung) leg is an open derivation target and is deliberately **not**
formalised as an accepted input.
-/

namespace QOU.Molecular

/-- **Orbital count of principal shell `n` is `n²`.**  The number of orbital
    sub-states in shell `n` is the sum of the sub-shell multiplicities `2ℓ+1`
    over `ℓ = 0, …, n-1` — the sum of the first `n` odd numbers.  This is the
    `q → 1` value of the angular `q`-dimension self-square `[n]_q²`. -/
-- Ref: [leitner2026] quantum-observable-universe/molecular-construction/shell-capacity-self-square.md
theorem orbital_n_squared (n : ℕ) :
    ∑ l ∈ Finset.range n, (2 * l + 1) = n ^ 2 := by
  induction n with
  | zero => simp
  | succ k ih => rw [Finset.sum_range_succ, ih]; ring

/-- **Shell capacity as a self-square.**  Principal shell `n` holds `2n²`
    electrons: the spin factor `2` times the orbital count
    `n² = ∑_{ℓ<n} (2ℓ+1)`.  Equivalently the bar-even self-square `2[n]_q²`
    evaluated at `q = 1`.  The doubling is the self-fusion of one angular object,
    not a product of two `SU(2)` factors. -/
-- Ref: [leitner2026] quantum-observable-universe/molecular-construction/shell-capacity-self-square.md
theorem shell_capacity_self_square (n : ℕ) :
    ∑ l ∈ Finset.range n, 2 * (2 * l + 1) = 2 * n ^ 2 := by
  induction n with
  | zero => simp
  | succ k ih => rw [Finset.sum_range_succ, ih]; ring

/-! ### The `q`-Clebsch–Gordan identity before specialisation

Write `x = q²` and `S x m = ∑_{j<m} x^j`, so that `q^{m-1} [m]_q = S x m`. Multiplying
`[n]_q² = ∑_{ℓ<n} [2ℓ+1]_q` by `q^{2(n-1)}` turns it into the polynomial identity
`(S x n)² = ∑_{ℓ<n} x^{n-1-ℓ} S x (2ℓ+1)`, which holds in every commutative ring, with no
division and no inverse of `q`. At `x = 1` every `S x m` is `m`, which is
`orbital_n_squared`. -/

/-- The cleared `q`-integer `S x m = 1 + x + ⋯ + x^{m-1}` (`= q^{m-1}[m]_q` at `x = q²`). -/
def qIntCleared {R : Type*} [CommRing R] (x : R) (m : ℕ) : R :=
  ∑ j ∈ Finset.range m, x ^ j

/-- `S x (m + 1) = S x m + x^m`. -/
theorem qIntCleared_succ {R : Type*} [CommRing R] (x : R) (m : ℕ) :
    qIntCleared x (m + 1) = qIntCleared x m + x ^ m := by
  simp only [qIntCleared, Finset.sum_range_succ]

/-- `(1 - x) · S x m = 1 - x^m`: the telescoping that replaces division by `q - q⁻¹`. -/
theorem one_sub_mul_qIntCleared {R : Type*} [CommRing R] (x : R) (m : ℕ) :
    (1 - x) * qIntCleared x m = 1 - x ^ m := by
  induction m with
  | zero => simp [qIntCleared]
  | succ k ih =>
    rw [qIntCleared_succ, mul_add, ih]
    ring

/-- `S x (a + b) = S x a + x^a · S x b`. -/
theorem qIntCleared_add {R : Type*} [CommRing R] (x : R) (a b : ℕ) :
    qIntCleared x (a + b) = qIntCleared x a + x ^ a * qIntCleared x b := by
  induction b with
  | zero => simp [qIntCleared]
  | succ k ih =>
    rw [← add_assoc, qIntCleared_succ, ih, qIntCleared_succ]
    ring

/-- **The `q`-Clebsch–Gordan self-square, cleared of denominators.** For every `x` in a
commutative ring, `(S x n)² = ∑_{ℓ<n} x^{n-1-ℓ} · S x (2ℓ+1)`. At `x = q²` this is
`q^{2(n-1)}` times `[n]_q² = ∑_{ℓ<n} [2ℓ+1]_q`. -/
theorem qIntCleared_self_square {R : Type*} [CommRing R] (x : R) (n : ℕ) :
    qIntCleared x n ^ 2 =
      ∑ l ∈ Finset.range n, x ^ (n - 1 - l) * qIntCleared x (2 * l + 1) := by
  induction n with
  | zero => simp [qIntCleared]
  | succ k ih =>
    rw [Finset.sum_range_succ]
    have hshift : ∑ l ∈ Finset.range k, x ^ (k + 1 - 1 - l) * qIntCleared x (2 * l + 1)
        = x * ∑ l ∈ Finset.range k, x ^ (k - 1 - l) * qIntCleared x (2 * l + 1) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun l hl => ?_
      have hlk : l < k := Finset.mem_range.mp hl
      rw [show k + 1 - 1 - l = (k - 1 - l) + 1 by omega, pow_succ]
      ring
    rw [hshift, ← ih, show k + 1 - 1 - k = 0 by omega, pow_zero, one_mul,
      show 2 * k + 1 = k + (k + 1) by ring, qIntCleared_add x k (k + 1), qIntCleared_succ x k]
    linear_combination (qIntCleared x k) * one_sub_mul_qIntCleared x k

/-- At `x = 1` the cleared `q`-integer is `m`, so the self-square specialises to the
orbital count `orbital_n_squared`. -/
theorem qIntCleared_one {R : Type*} [CommRing R] (m : ℕ) : qIntCleared (1 : R) m = m := by
  simp [qIntCleared]

/-- **`prop:shell-capacity-self-square`, bundled.** The orbital count `n²`, the capacity
`2n²`, and the `q`-Clebsch–Gordan self-square in cleared form for every `x` of every
commutative ring; at `x = 1` the cleared `q`-integers are the integers, so the first two
are the `q → 1` values of the third. -/
theorem shell_capacity_q_self_square (n : ℕ) :
    (∑ l ∈ Finset.range n, (2 * l + 1) = n ^ 2)
      ∧ (∑ l ∈ Finset.range n, 2 * (2 * l + 1) = 2 * n ^ 2)
      ∧ (∀ (R : Type) [CommRing R] (x : R), qIntCleared x n ^ 2 =
          ∑ l ∈ Finset.range n, x ^ (n - 1 - l) * qIntCleared x (2 * l + 1))
      ∧ (∀ (R : Type) [CommRing R] (m : ℕ), qIntCleared (1 : R) m = m) :=
  ⟨orbital_n_squared n, shell_capacity_self_square n,
    fun _ _ x => qIntCleared_self_square x n, fun _ _ m => qIntCleared_one m⟩

end QOU.Molecular
