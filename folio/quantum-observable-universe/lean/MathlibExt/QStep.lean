import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The q-steps: one upstream definition (`def:q-step`, owner card U1, 2026-11-30)

A `q`-deformed "one step" is written in several inequivalent ways across the corpus. This module
names them once, over any commutative ring with `q * qinv = 1`, together with the exact relations
between them, so that each downstream block cites which step it uses instead of re-choosing.

* `stepFwd q = q - 1`, the forward step. The speed of light is `c_q = 1/stepFwd`.
* `stepBwd qinv = 1 - qinv`, the backward step. It is the quantum Planck constant `ℏ_q`, and the
  Reeb tick is `t_P = 1/stepBwd`.
* `stepTwo q qinv = q - qinv`, the two-sided step `h` of the Hecke relation `σ - σ⁻¹ = h`.
* `qIntSym q qinv n = Σ_{i<n} q^i qinv^(n-1-i)`, the symmetric `q`-integer `[n]_q`.

Relations (`stepTwo_eq_fwd_add_bwd`, `stepTwo_eq_succ_mul_bwd`, `stepFwd_eq_q_mul_bwd`,
`weights_add_bwd`, `qIntSym_mul_stepTwo`): `h = Δ₊ + Δ₋ = (q + 1)Δ₋`, `Δ₊ = qΔ₋`, `q⁻¹ + Δ₋ = 1`,
`[n]_q h = qⁿ - q⁻ⁿ`. No value is changed by this module: it only names what is already used.
-/

namespace QStep

variable {R : Type*} [CommRing R]

/-- The forward `q`-step `Δ₊ = q - 1`. -/
abbrev stepFwd (q : R) : R := q - 1

/-- The backward `q`-step `Δ₋ = 1 - q⁻¹` (the quantum Planck constant `ℏ_q`). -/
abbrev stepBwd (qinv : R) : R := 1 - qinv

/-- The two-sided `q`-step `h = q - q⁻¹`. -/
abbrev stepTwo (q qinv : R) : R := q - qinv

/-- The symmetric `q`-integer `[n]_q = Σ_{i<n} qⁱ (q⁻¹)^(n-1-i)`. -/
def qIntSym (q qinv : R) (n : ℕ) : R := ∑ i ∈ Finset.range n, q ^ i * qinv ^ (n - 1 - i)

/-- `h = Δ₊ + Δ₋`. -/
theorem stepTwo_eq_fwd_add_bwd (q qinv : R) : stepTwo q qinv = stepFwd q + stepBwd qinv := by
  unfold stepTwo stepFwd stepBwd; ring

/-- `h = (q + 1) Δ₋`. -/
theorem stepTwo_eq_succ_mul_bwd {q qinv : R} (hq : q * qinv = 1) :
    stepTwo q qinv = (q + 1) * stepBwd qinv := by
  unfold stepTwo stepBwd; linear_combination hq

/-- `Δ₊ = q Δ₋`. -/
theorem stepFwd_eq_q_mul_bwd {q qinv : R} (hq : q * qinv = 1) :
    stepFwd q = q * stepBwd qinv := by
  unfold stepFwd stepBwd; linear_combination hq

/-- The convex weight pair: `q⁻¹ + Δ₋ = 1`. -/
theorem weights_add_bwd (qinv : R) : qinv + stepBwd qinv = 1 := by
  unfold stepBwd; ring

/-- `[n]_q h = qⁿ - q⁻ⁿ`. -/
theorem qIntSym_mul_stepTwo (q qinv : R) (n : ℕ) :
    qIntSym q qinv n * stepTwo q qinv = q ^ n - qinv ^ n := by
  unfold qIntSym stepTwo; exact geom_sum₂_mul q qinv n

/-- `[n]_q` is unchanged when `q` and `q⁻¹` are exchanged. -/
theorem qIntSym_swap (q qinv : R) (n : ℕ) : qIntSym qinv q n = qIntSym q qinv n :=
  geom_sum₂_comm qinv q n

/-- `[n + 1]_q = q [n]_q + q⁻ⁿ`. -/
theorem qIntSym_succ (q qinv : R) (n : ℕ) :
    qIntSym q qinv (n + 1) = q * qIntSym q qinv n + qinv ^ n := by
  rw [qIntSym, qIntSym, Finset.sum_range_succ', Finset.mul_sum]
  congr 1
  · refine Finset.sum_congr rfl fun i hi => ?_
    rw [pow_succ', mul_assoc]; congr 3; omega
  · simp

/-- `[2]_q = q + q⁻¹`. -/
theorem qIntSym_two (q qinv : R) : qIntSym q qinv 2 = q + qinv := by
  simp [qIntSym, Finset.sum_range_succ]; ring

end QStep
