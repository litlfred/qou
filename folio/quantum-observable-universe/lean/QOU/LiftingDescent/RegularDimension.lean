import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The regularised quantum dimension of the regular object (bean `qou-m2tr`)

By quantum Peter–Weyl, `A = ⊕_j V_j ⊗ V_j^*`, so `dim_q A = Σ_{n≥1} [n]_q²`, which diverges at
`q > 1`. Write `h² [n]² = q^{2n} + q^{-2n} − 2`. The geometric parts have a forced regularisation:
the only value `S` with `S = x + x S` (shift invariance) is `x/(1 − x)`.

* `geometric_pair_sum`: if `S₊ (1 − q²) = q²` and `S₋ (1 − q⁻²) = q⁻²` (the shift-invariant values of
  `Σ q^{2n}` and `Σ q^{-2n}`), then `S₊ + S₋ = −1`, whenever `q² − 1` is a unit.
* `regular_dim_zero_iff`: with `Z` the regularised `Σ_{n≥1} 1`, the regularised
  `D = Σ [n]²` satisfies `h² D = S₊ + S₋ − 2Z`, so `h² D = 0` iff `2Z = −1`, i.e. iff `Z = ζ(0) = −1/2`
  (the zeta value). The constant part has no shift-invariant value (`Z = 1 + Z` has no solution), so
  `Z` is the one choice; zeta regularisation gives `dim_q A = 0`.

Any commutative ring, `q : Rˣ`. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.Descent.RegularDimension

variable {R : Type*} [CommRing R]

theorem geometric_pair_sum (q : Rˣ) (hu : IsUnit ((q : R) ^ 2 - 1)) (Sp Sm : R)
    (hp : Sp * (1 - (q : R) ^ 2) = (q : R) ^ 2)
    (hm : Sm * (1 - (↑q⁻¹ : R) ^ 2) = (↑q⁻¹ : R) ^ 2) :
    Sp + Sm = -1 := by
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  have hm' : Sm * ((q : R) ^ 2 - 1) = 1 := by
    linear_combination (q : R) ^ 2 * hm + (Sm + 1) * ((q:R) * ↑q⁻¹ + 1) * hq
  have h : (Sp + Sm) * ((q : R) ^ 2 - 1) = (-1) * ((q : R) ^ 2 - 1) := by
    linear_combination -hp + hm'
  exact hu.mul_right_cancel h

theorem constant_has_no_shift_value (Z : R) [Nontrivial R] : Z ≠ 1 + Z := by
  intro h
  have : (1 : R) = 0 := by linear_combination -h
  exact one_ne_zero this

theorem regular_dim_zero_iff (q : Rˣ) (hu : IsUnit ((q : R) ^ 2 - 1)) (Sp Sm Z H : R)
    (hp : Sp * (1 - (q : R) ^ 2) = (q : R) ^ 2)
    (hm : Sm * (1 - (↑q⁻¹ : R) ^ 2) = (↑q⁻¹ : R) ^ 2)
    (hH : H = Sp + Sm - 2 * Z) :
    H = 0 ↔ 2 * Z = -1 := by
  rw [hH, geometric_pair_sum q hu Sp Sm hp hm]
  constructor
  · intro h; linear_combination -h
  · intro h; linear_combination -h

end QOU.Descent.RegularDimension
