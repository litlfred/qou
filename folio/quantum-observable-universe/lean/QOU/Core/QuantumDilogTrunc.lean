import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Order.Ring.Abs

/-!
# QOU.Core.QuantumDilogTrunc — finite truncations of the quantum dilogarithm, over a commutative ring

The `N`-step product `Φ_q^{[N]}(z) = ∏_{k=1}^N (1 − q^{−k} z)⁻¹` and the `N`-step
symmetric `q`-dilogarithm partial sum `Li₂^{q,[N]}(z) = ∑_{n=1}^N zⁿ / (n·[n]_q)`, with
the symmetric bracket `[n]_q = ∑_{j=0}^{n−1} q^{n−1−2j}`. They are finite sums and
products, so they are defined over any commutative ring (the tower term `−Li₂^{q,[N]}(−|V|)`
over an ordered commutative ring, for the absolute value). Every inverse is `Ring.inverse`
(the inverse of a unit, `0` elsewhere) and a negative power `q^{−m}` is
`(Ring.inverse q)^m`; over a field `Ring.inverse_eq_inv` turns these back into `x⁻¹` and
`zpow`, so at `K = ℝ` the definitions are the old real ones, value for value (including
the conventions `0⁻¹ = 0`, `0^{−m} = 0` at `q = 0`).

Extracted from `QOU/Transcendental/QCalculus/QuantumDilogarithmReal.lean` (per-theorem
transcendental strangler, batch 2, bean `qou-tnz8`; §7e of `skills/local/qou-lean-rules.md`),
where they were stated over `ℝ`; that file now names the `ℝ` instances and re-exports the
lemmas below. Nothing here uses analysis.

What the lemmas say: at `z = 0` the product is `1`, the partial sum is `0` and the tower
term is `0`; hence the product is never the reflected partial sum `−Li₂^{q,[N]}(−z)` as
functions, and at `0` the product differs from the tower term.

-- Ref: [kashaev1997] Kashaev, Lett. Math. Phys. 39 (1997) 269–275

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.Core.QuantumDilogTrunc

open Finset

section Ring

variable {K : Type*} [CommRing K]

/-- Integer power `q^m` over a commutative ring: `q^m` for `m ≥ 0`, and
`(Ring.inverse q)^{−m}` for `m < 0` (over a field this is `zpow`). -/
noncomputable def intPow (q : K) (m : ℤ) : K :=
  if 0 ≤ m then q ^ m.toNat else Ring.inverse q ^ (-m).toNat

/-- Symmetric `q`-bracket `[n]_q = ∑_{j=0}^{n−1} q^{n−1−2j}` (so `[1]_q = 1`). -/
noncomputable def qBracketSym (q : K) (n : ℕ) : K :=
  ∑ j ∈ range n, intPow q ((n : ℤ) - 1 - 2 * (j : ℤ))

/-- Finite product approximant `Φ_q^{[N]}(z) = ∏_{k=1}^N (1 − q^{−k} z)⁻¹`, the inverses
taken with `Ring.inverse`. -/
noncomputable def phiQTrunc (N : ℕ) (q z : K) : K :=
  ∏ k ∈ range N, Ring.inverse (1 - Ring.inverse (q ^ (k + 1)) * z)

/-- Finite partial sum `Li₂^{q,[N]}(z) = ∑_{n=1}^N zⁿ / (n·[n]_q)`, the division taken
with `Ring.inverse`. -/
noncomputable def li2QTrunc (N : ℕ) (q z : K) : K :=
  ∑ k ∈ range N, z ^ (k + 1) * Ring.inverse (((k + 1 : ℕ) : K) * qBracketSym q (k + 1))

/-- At `z = 0` the truncated product is `1`: every factor is `(1 − 0)⁻¹ = 1`. -/
@[simp]
theorem phiQTrunc_at_zero (N : ℕ) (q : K) : phiQTrunc N q 0 = 1 := by
  simp [phiQTrunc, Ring.inverse_one]

/-- At `z = 0` the truncated partial sum is `0`: every term has a factor `0^{k+1} = 0`. -/
@[simp]
theorem li2QTrunc_at_zero (N : ℕ) (q : K) : li2QTrunc N q 0 = 0 := by
  unfold li2QTrunc
  refine sum_eq_zero fun k _ => ?_
  rw [zero_pow (Nat.succ_ne_zero k), zero_mul]

/-- The truncated product is not the reflected truncated partial sum: it is false that
`Φ_q^{[N]}(z) = −Li₂^{q,[N]}(−z)` for all `q, z` (at `q = 1, z = 0` the two sides are `1`
and `0`). -/
theorem phiQTrunc_ne_li2QTrunc [Nontrivial K] (N : ℕ) :
    ¬ (∀ q z : K, phiQTrunc N q z = -li2QTrunc N q (-z)) := by
  intro h
  have h0 := h 1 0
  rw [phiQTrunc_at_zero, neg_zero, li2QTrunc_at_zero, neg_zero] at h0
  exact one_ne_zero h0

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Tower partial sum `−Li₂^{q,[N]}(−|V|)`. -/
noncomputable def towerTermTrunc (N : ℕ) (q V : K) : K :=
  -li2QTrunc N q (-|V|)

/-- At `V = 0` the tower term is `0`. -/
@[simp]
theorem towerTermTrunc_at_zero (N : ℕ) (q : K) : towerTermTrunc N q 0 = 0 := by
  simp [towerTermTrunc]

/-- At `0` the truncated product (`= 1`) differs from the tower term (`= 0`). -/
theorem phiQTrunc_at_zero_ne_towerTermTrunc_at_zero (N : ℕ) (q : K) :
    phiQTrunc N q 0 ≠ towerTermTrunc N q 0 := by
  rw [phiQTrunc_at_zero, towerTermTrunc_at_zero]
  exact one_ne_zero

end Ordered

end QOU.Core.QuantumDilogTrunc
