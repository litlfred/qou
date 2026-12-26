import Mathlib.Tactic
import QOU.Core.QStep

/-!
# QOU.OneDim.TLIsXXZChain — the anisotropy of the Temperley–Lieb chain exceeds `1`

Serves `prop:aether-massive-regime`.

`R` is a commutative ring, `q·qi = 1`, and the anisotropy is an element `Δ` with
`2Δ = q + qi`. Nothing requires `2` to be invertible, and where `2` is a zero divisor `Δ` is an
extra choice.

* `twoMul_eq`, `twoInv_eq` — `2Δ + h = 2q` and `2Δ − h = 2qi` for the Hecke parameter
  `h = q − qi`. They are the two diagonal entries of the bond identity
  `QOU.Braiding.XXZChain.neg_two_tlGen`, whose sum over the chain is
  `QOU.Braiding.XXZChain.neg_two_sum_tlGen`.
* `one_lt_anisotropy`, `eq_one_of_anisotropy_le` — in a linearly ordered commutative ring, for
  `q > 0`: `Δ > 1` when `q ≠ 1`, and `Δ ≤ 1` forces `q = 1`.

-- Ref: [jones1985] https://doi.org/10.1090/S0273-0979-1985-15304-2
-- Ref: [jimbo1986] https://doi.org/10.1007/BF00400222
-/

namespace QOU.OneDim

section Algebraic

variable {R : Type*} [CommRing R] {q qi Δ : R}

/-- The Temperley–Lieb loop weight `δ = q + qi`, the scalar in `e² = δ·e`. -/
def tlLoop (q qi : R) : R := q + qi

/-- The Hecke parameter `h = q − qi`, the coefficient in `σ² = h·σ + 1`. -/
def heckeH (q qi : R) : R := QStep.stepTwo q qi

/-- `2Δ + h = 2q`: the diagonal entry of `2e` on `+−`. -/
theorem twoMul_eq (hΔ : 2 * Δ = tlLoop q qi) : 2 * Δ + heckeH q qi = 2 * q := by
  rw [hΔ, tlLoop, heckeH, QStep.stepTwo]; ring

/-- `2Δ − h = 2qi`: the diagonal entry of `2e` on `−+`. -/
theorem twoInv_eq (hΔ : 2 * Δ = tlLoop q qi) : 2 * Δ - heckeH q qi = 2 * qi := by
  rw [hΔ, tlLoop, heckeH, QStep.stepTwo]; ring

/-- `δ + h = 2q`: the loop weight and the Hecke parameter are the even and odd parts of `2q`. -/
theorem tlLoop_add_heckeH (q qi : R) : tlLoop q qi + heckeH q qi = 2 * q := by
  rw [tlLoop, heckeH, QStep.stepTwo]; ring

/-- `q·(2Δ − 2) = (q − 1)²`. -/
theorem mul_two_anisotropy_sub (hqi : q * qi = 1) (hΔ : 2 * Δ = tlLoop q qi) :
    q * (2 * Δ - 2) = (q - 1) ^ 2 := by
  rw [hΔ, tlLoop]; linear_combination hqi

end Algebraic

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q qi Δ : R}

/-- **The anisotropy exceeds `1`** for every positive `q ≠ 1`, in any linearly ordered commutative
ring; over `ℝ` this is `cosh (log q) > 1`. -/
theorem one_lt_anisotropy (hqi : q * qi = 1) (hΔ : 2 * Δ = tlLoop q qi) (hpos : 0 < q)
    (hne : q ≠ 1) : 1 < Δ := by
  have h : 0 < q * (2 * Δ - 2) := by
    rw [mul_two_anisotropy_sub hqi hΔ]; exact sq_pos_of_ne_zero (sub_ne_zero.mpr hne)
  have := (mul_pos_iff_of_pos_left hpos).mp h
  linarith

/-- An anisotropy at or below `1` forces `q = 1`. -/
theorem eq_one_of_anisotropy_le (hqi : q * qi = 1) (hΔ : 2 * Δ = tlLoop q qi) (hpos : 0 < q)
    (h : Δ ≤ 1) : q = 1 := by
  by_contra hne
  exact absurd h (not_le.mpr (one_lt_anisotropy hqi hΔ hpos hne))

end Ordered

end QOU.OneDim
