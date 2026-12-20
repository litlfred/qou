/-
Copyright (c) 2026 QOU authors. Released under CC BY 4.0.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Spin-isospin channel weights of a zero-range force

A zero-range force `t (1 + x P_σ) δ(r)` acts only in relative S-waves, which are spatially symmetric,
so by antisymmetry only the channels `(S, T) = (0, 1)` and `(1, 0)` see it. `P_σ = -1` for `S = 0`
and `+1` for `S = 1`; the spin multiplicities are 1 and 3, out of 4.

* A like pair (pp or nn) is pure `T = 1`: weight `w_like = (1/4)(1 - x)`.
* A pn product state is half `T = 1`, half `T = 0`:
  `w_pn = (1/2)(1/4)(1 - x) + (1/2)(3/4)(1 + x)`.

Multiplied out (no division): `4 w_like = 1 - x` and `8 w_pn = 4 + 2x`.

Under random mixing, `Z = (A - D)/2` protons and `N = (A + D)/2` neutrons, the pair energy
`-g [w_pn Z N + (1/2) w_like (Z² + N²)]` splits into a volume part in `A²` and an isovector part in
`D²` (`pairEnergy_split`), and the isovector-to-volume ratio of the weights is
`(w_pn - w_like)/(w_pn + w_like) = (2x + 1)/3` (`isovector_ratio`). That is the factor of the
corpus contact-force Lane coefficient (`WignerContactLaneCoefficient.lean`, arm L1): the
`(2x + 1)/3` there is the S-wave channel count here.
-- Ref: [vautherin-brink1972] https://doi.org/10.1103/PhysRevC.5.626
-/

namespace QOU.Nuclear.ZeroRangeChannel

variable {R : Type*} [CommRing R]

/-- `8 ×` pair weight of a like pair. -/
def wLike8 (x : R) : R := 2 * (1 - x)

/-- `8 ×` pair weight of a pn pair: `(1/2)(1/4)(1 - x) + (1/2)(3/4)(1 + x)`, times 8. -/
def wPn8 (x : R) : R := (1 - x) + 3 * (1 + x)

theorem wPn8_eq (x : R) : wPn8 x = 4 + 2 * x := by unfold wPn8; ring

/-- Difference and sum of the weights: `8(w_pn - w_like) = 2 (2x + 1)` and `8(w_pn + w_like) = 6`.
So the isovector-to-volume ratio is `(2x + 1)/3`. -/
theorem isovector_ratio (x : R) :
    wPn8 x - wLike8 x = 2 * (2 * x + 1) ∧ wPn8 x + wLike8 x = 6 := by
  unfold wPn8 wLike8; constructor <;> ring

/-- Random-mixing pair energy. With `2z = A - D` protons and `2n = A + D` neutrons,
`8 (w_pn z n) + 4 (w_like (z² + n²)) = 2 ((w_pn + w_like) A² - (w_pn - w_like) D²)`:
four times `w_pn Z N + (1/2) w_like (Z² + N²)` is a volume part in `A²` minus an isovector part in `D²`. -/
theorem pairEnergy_split (wp wl z n A D : R) (hz : 2 * z = A - D) (hn : 2 * n = A + D) :
    8 * (wp * z * n) + 4 * (wl * (z ^ 2 + n ^ 2)) =
      2 * ((wp + wl) * A ^ 2 - (wp - wl) * D ^ 2) := by
  linear_combination (4 * wp * n + wl * (2 * z + (A - D))) * hz
    + (2 * wp * (A - D) + wl * (2 * n + (A + D))) * hn

end QOU.Nuclear.ZeroRangeChannel
