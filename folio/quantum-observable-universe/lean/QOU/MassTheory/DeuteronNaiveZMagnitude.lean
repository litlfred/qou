/-
# The naive interface magnitude `z = 1/[2]_v` at `A = 2` and `A = 4`

Let `v² = q` with `q > 0`, and let `z = 1/[2]_v`, so that `z² = q/(q+1)²`. The exchange graph of
the deuteron is `K₂`, with spectrum `{±1}` and interface determinant `1 − z²`. The complete graph
at `A = 4` has spectrum `{±√5, ±1}` and determinant `(1 − 5z²)(1 − z²)`.

Everything here is stated after multiplying by `(q+1)²`, so it holds in any ordered commutative
ring and no value of `q` is chosen:

* at `A = 2` the determinant is positive for every `q > 0`, so `z` is admissible there;
* at `A = 4` the first factor is negative exactly when `q² + 1 < 3q`, so `z` is excluded there on
  that interval, which contains the physical `q`;
* the dressing factor `1/(1 − z²)` never exceeds `4/3`, so one interface multiplies a binding by at
  most `4/3`.

Comparison with data (not used by any theorem): the undressed deuteron binding is `0.380 MeV`
against a measured `2.2246 MeV`, a ratio of `5.85`, far above `4/3`. So `z` is excluded where it is
needed and insufficient where it is admissible. See
`docs/audits/2026-08-02-a4-interface-magnitude-one-scalar-gate.md` and
`QOU/MassTheory/A4InterfaceMagnitude.lean`.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic

namespace QOU.MassTheory.DeuteronNaiveZMagnitude

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Admissible at `A = 2`.** `(q+1)²·(1 − z²) = (q+1)² − q > 0` for every `q > 0`. -/
theorem detK2_pos {q : R} (hq : 0 < q) : 0 < (q + 1) ^ 2 - q := by
  nlinarith [sq_nonneg q]

/-- **Excluded at `A = 4` exactly when `q² + 1 < 3q`.** The factor `(q+1)²·(1 − 5z²)` is
`(q+1)² − 5q`. -/
theorem detK4_factor_neg_iff (q : R) : (q + 1) ^ 2 - 5 * q < 0 ↔ q ^ 2 + 1 < 3 * q := by
  constructor <;> intro h <;> linarith [show (q + 1) ^ 2 - 5 * q = q ^ 2 + 1 - 3 * q by ring]

/-- **One interface factor is at most `4/3`.** If `B` is the binding `B₀ ≥ 0` dressed by
`1/(1 − z²)`, that is `B·((q+1)² − q) = B₀·(q+1)²`, then `3B ≤ 4B₀`. Equality needs `q = 1`. -/
theorem one_interface_factor_le {q B₀ B : R} (hq : 0 < q) (hB₀ : 0 ≤ B₀)
    (h : B * ((q + 1) ^ 2 - q) = B₀ * (q + 1) ^ 2) : 3 * B ≤ 4 * B₀ := by
  refine le_of_mul_le_mul_right ?_ (detK2_pos hq)
  have key : 4 * B₀ * ((q + 1) ^ 2 - q) - 3 * B * ((q + 1) ^ 2 - q) = B₀ * (q - 1) ^ 2 := by
    linear_combination (-3) * h
  linarith [mul_nonneg hB₀ (sq_nonneg (q - 1))]

/-- **The deuteron is not a closed-shell singlet.** The antisymmetriser on `A` nucleon flavours has
rank `C(4, A)`: six at `A = 2` and one at `A = 4`, so the `A = 4` singlet cumulant does not
transfer to the deuteron. -/
theorem deuteron_not_singlet : Nat.choose 4 2 = 6 ∧ Nat.choose 4 4 = 1 := by decide

end QOU.MassTheory.DeuteronNaiveZMagnitude
