import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# `prop:borromean-bloch-group-element` — the Borromean Jones polynomial in `h = q − q⁻¹`

Sibling for content block [`prop:borromean-bloch-group-element`](borromean-bloch-group-element.md)
(renamed from `conj:borromean-bloch-group-element`, owner card tap 2027-01-01).

The Jones polynomial of the Borromean rings, in the variable `t`, is
`V(t) = −t³ + 3t² − 2t + 4 − 2t⁻¹ + 3t⁻² − t⁻³`, with `V(1) = 4`. Put `t = q²` and
`h = q − q⁻¹`. The statement is proved over any commutative ring in which `q` is a unit; the
inverse is a second variable `qi` with `q * qi = 1`, so no fraction appears.

* `borromeanJones q qi` is `V(q²)`, written with `t = q²` and `t⁻¹ = qi²`.
* `u_eq_h_sq_add_two`: `t + t⁻¹ = h² + 2`.
* `borromean_jones_u_form`: `V = −u³ + 3u² + u − 2` with `u = t + t⁻¹`.
* `borromean_jones_h_expansion`: `V(q²) = 4 + h² − 3h⁴ − h⁶`.
* `borromean_jones_div_four`: over a field of characteristic `0`,
  `V(q²)/4 = 1 + h²/4 − (3/4)h⁴ − h⁶/4`.
* `h_sq_add_four`: `h² + 4 = [2]_q² = (q + q⁻¹)²`, the denominator of the Markov trace of the
  Borromean braid in `prop:borromean-markov-trace-closed-form`, which is a different quantity.

This is the Jones polynomial in `t = q²` normalised by its value `4` at `q = 1`. It is not the
Markov trace in another chart. No `sorry`, no `axiom`, no class.

The file it replaces (an `8G` derivation from an assumed `D(i) = G`, plus the `h⁴` shadow
`−6G`) is in the Recycle Bin at
`fsh-guts/retired-lean/borromean-bloch-regulator-2027-01-01/`.
-/

namespace QOU.MassTheory.BorromeanJonesExpansion

variable {R : Type*} [CommRing R]

/-- The Jones polynomial of the Borromean rings at `t = q²`, with `qi = q⁻¹`. -/
def borromeanJones (q qi : R) : R :=
  -(q ^ 2) ^ 3 + 3 * (q ^ 2) ^ 2 - 2 * q ^ 2 + 4 - 2 * qi ^ 2 + 3 * (qi ^ 2) ^ 2 - (qi ^ 2) ^ 3

/-- At `q = 1` the polynomial takes the value `4`. -/
theorem borromeanJones_one : borromeanJones (1 : R) 1 = 4 := by
  unfold borromeanJones; ring

/-- `u = t + t⁻¹ = h² + 2`. -/
theorem u_eq_h_sq_add_two (q qi : R) (hqi : q * qi = 1) :
    q ^ 2 + qi ^ 2 = (q - qi) ^ 2 + 2 := by
  linear_combination 2 * hqi

/-- `V = −u³ + 3u² + u − 2` with `u = t + t⁻¹`. -/
theorem borromean_jones_u_form (q qi : R) (hqi : q * qi = 1) :
    borromeanJones q qi =
      -(q ^ 2 + qi ^ 2) ^ 3 + 3 * (q ^ 2 + qi ^ 2) ^ 2 + (q ^ 2 + qi ^ 2) - 2 := by
  unfold borromeanJones
  linear_combination 3 * (q * qi + 1) * (q ^ 2 + qi ^ 2 - 2) * hqi

/-- **Exact expansion.** `V(q²) = 4 + h² − 3h⁴ − h⁶` with `h = q − q⁻¹`. -/
theorem borromean_jones_h_expansion (q qi : R) (hqi : q * qi = 1) :
    borromeanJones q qi = 4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6 := by
  rw [borromean_jones_u_form q qi hqi, u_eq_h_sq_add_two q qi hqi]
  ring

/-- `h² + 4 = (q + q⁻¹)²`. -/
theorem h_sq_add_four (q qi : R) (hqi : q * qi = 1) :
    (q - qi) ^ 2 + 4 = (q + qi) ^ 2 := by
  linear_combination (-4) * hqi

/-- Normalised by `V(1) = 4`: the `h²` coefficient is `1/4` and the `h⁴` coefficient `−3/4`. -/
theorem borromean_jones_div_four {K : Type*} [Field K] [CharZero K] (q qi : K)
    (hqi : q * qi = 1) :
    borromeanJones q qi / 4 =
      1 + (1 / 4) * (q - qi) ^ 2 - (3 / 4) * (q - qi) ^ 4 - (1 / 4) * (q - qi) ^ 6 := by
  rw [borromean_jones_h_expansion q qi hqi]
  ring

end QOU.MassTheory.BorromeanJonesExpansion
