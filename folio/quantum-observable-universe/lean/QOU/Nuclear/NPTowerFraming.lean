import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Premise N: the tower factor's framing grades

Audit `docs/audits/2026-12-14-np-premise-n-galois.md`; preregistration
`computations/probes/np_c3_proof/PREREGISTRATION-premise-n-galois.md`.

With `ħ = 1 − q⁻¹`, `hbar_sq` gives `ħ² = q⁻¹·([2] − 2)`. So each tower term `ħ^{2k}` is the framing monomial
`q^{−k}` times the power `([2] − 2)^k` of an element of the vacuum ring `k = ℤ[[2]]`, which is symmetric under
`q ↔ q⁻¹`. The probe shows that the summed tower `T = 1/(1 − ħ²)` is not a single framing monomial times a symmetric
element (`q^a T` is not symmetric for any `|a| ≤ 6`). The tower is therefore the one factor of the C3 cell that mixes
framing grades.

Ring-first, no fractions (`q * qi = 1`), no measured value.
-/

namespace QOU.Nuclear.NPTowerFraming

variable {R : Type*} [CommRing R]

/-- `ħ² = q⁻¹([2] − 2)`, with `ħ = 1 − q⁻¹`. -/
theorem hbar_sq {q qi : R} (hq : q * qi = 1) : (1 - qi) ^ 2 = qi * ((q + qi) - 1 - 1) := by
  linear_combination (-1 : R) * hq

/-- Each tower term is framing `q^{−k}` times `([2] − 2)^k`. -/
theorem hbar_pow_even {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    ((1 - qi) ^ 2) ^ k = qi ^ k * ((q + qi) - 1 - 1) ^ k := by
  rw [hbar_sq hq, mul_pow]

end QOU.Nuclear.NPTowerFraming

namespace QOU.Nuclear.NPTowerFraming

variable {R : Type*} [CommRing R]

/-- **The braid's Galois-paired diagonal inverts the tower.** With `q(1 − ħ) = 1`, the diagonal
`D(q, q⁻¹) = 1 − ħ²` of the ħ-jets of the braid eigenvalue `q` and its bar image `q⁻¹ = 1 − ħ` is the inverse of
the tower `T = D(q, q)` (probe F1, F2). -/
theorem tower_mul_bar_diagonal {H T : R} (hT : T * (1 - H ^ 2) = 1) : T * ((1 - H) * (1 + H)) = 1 := by
  linear_combination hT

/-- **The framing-free tower is Fibonacci in ħ.** If `q(1 − ħ) = 1` and `T_sym(3 − q − q⁻¹) = 1` with
`q⁻¹ = 1 − ħ`, then `T_sym(1 − ħ − ħ²) = 1 − ħ`. -/
theorem tsym_fibonacci {q H Ts : R} (hq : q * (1 - H) = 1)
    (hTs : Ts * ((1 + 1 + 1) - q - (1 - H)) = 1) : Ts * (1 - H - H ^ 2) = 1 - H := by
  linear_combination (1 - H) * hTs + Ts * hq

end QOU.Nuclear.NPTowerFraming
