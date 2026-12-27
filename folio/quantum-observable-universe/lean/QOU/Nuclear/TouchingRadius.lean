import QOU.Nuclear.OneDensityOneLength

/-!
# What the touching radius of two saturated balls follows from

A fragment of `A` nucleons at one density is a ball with `4p·R³ = 3·A·v` (`p = π`, `v` the volume
per nucleon). The barrier radius of α decay is read as the touching distance `R = x + y` of the
daughter ball `x` and the α ball `y`.

**What follows from one density.**
* `ratio_cube`: `n·x³ = m·y³` for fragments of `m` and `n` nucleons. The shape of the touching pair
  does not depend on the density or on any length.
* `parent_cube`: the parent ball has `z³ = x³ + y³`.
* `touching_poly`: `R = x + y` is a root of the integer polynomial
  `(R³ − (a + c))³ = 27·a·c·R³`, with `a = x³`, `c = y³`; no cube root is taken.
* `touching_of_cell`: on the FCC cell with spacing `2d = 3ℓ` the coefficients are explicit in `ℓ³`.
* `parent_lt_touching`: the touching distance is strictly larger than the parent radius.

**What does not follow.**
* `rescale`: if `(x, y, v)` satisfies the density equations then so does `(t·x, t·y, t³·v)` for
  every `t`. The equations leave the length scale free.
* `scale_from_length`: once the volume per nucleon is given, the touching radius is unique. One
  length closes the gap and nothing less does.

That the barrier starts at the touching distance is a reading, not a theorem. No measured value
appears in this file.
-/

namespace QOU.Nuclear.TouchingRadius

/-- A ball of radius `R` holding `m` nucleons of volume `v` each: `4p·R³ = 3·m·v`. -/
def Saturated {K : Type*} [CommRing K] (p v m R : K) : Prop := 4 * p * R ^ 3 = 3 * m * v

section Ring

variable {K : Type*} [CommRing K]

/-- The density equations are homogeneous: they fix no length. -/
theorem rescale {p v m R : K} (t : K) (h : Saturated p v m R) :
    Saturated p (t ^ 3 * v) m (t * R) := by
  unfold Saturated at *
  linear_combination t ^ 3 * h

/-- One density fixes the ratio of the two radii (as cubes), whatever the density is. -/
theorem ratio_cube {p v m n x y : K} (hp : IsLeftRegular (4 * p)) (hx : Saturated p v m x)
    (hy : Saturated p v n y) : n * x ^ 3 = m * y ^ 3 := by
  unfold Saturated at *
  apply hp
  show 4 * p * (n * x ^ 3) = 4 * p * (m * y ^ 3)
  linear_combination n * hx - m * hy

/-- Nucleon number adds, so the cubes of the radii add. -/
theorem parent_cube {p v m n x y z : K} (hp : IsLeftRegular (4 * p)) (hx : Saturated p v m x)
    (hy : Saturated p v n y) (hz : Saturated p v (m + n) z) : z ^ 3 = x ^ 3 + y ^ 3 := by
  unfold Saturated at *
  apply hp
  show 4 * p * z ^ 3 = 4 * p * (x ^ 3 + y ^ 3)
  linear_combination hz - hx - hy

/-- The touching distance against the parent radius. -/
theorem touching_cube {x y z : K} (hz : z ^ 3 = x ^ 3 + y ^ 3) :
    (x + y) ^ 3 = z ^ 3 + 3 * (x * y) * (x + y) := by
  linear_combination -hz

/-- **The touching distance as a root of an integer polynomial in the two cubes.** -/
theorem touching_poly (x y : K) :
    ((x + y) ^ 3 - (x ^ 3 + y ^ 3)) ^ 3 = 27 * x ^ 3 * y ^ 3 * (x + y) ^ 3 := by ring

/-- **Touching distance on the FCC cell.** With spacing `2d = 3ℓ`, cell volume `v·s = d³`
(`s = √2`) and `N = 32ps`, the touching distance `R` of balls of `m` and `n` nucleons satisfies
`(N·R³ − 81(m + n)ℓ³)³ = 27·N·(81mℓ³)(81nℓ³)·R³`. -/
theorem touching_of_cell {p s ℓ d v m n x y : K} (hd : 2 * d = 3 * ℓ) (hv : v * s = d ^ 3)
    (hx : Saturated p v m x) (hy : Saturated p v n y) :
    (32 * p * s * (x + y) ^ 3 - 81 * (m + n) * ℓ ^ 3) ^ 3 =
      27 * (32 * p * s) * (81 * m * ℓ ^ 3) * (81 * n * ℓ ^ 3) * (x + y) ^ 3 := by
  have hx' := OneDensityOneLength.cell_reading p s ℓ d v x m hd hv hx
  have hy' := OneDensityOneLength.cell_reading p s ℓ d v y n hd hv hy
  rw [← hx', ← hy', show 81 * (m + n) * ℓ ^ 3 = 32 * p * s * x ^ 3 + 32 * p * s * y ^ 3 by
    rw [hx', hy']; ring]
  ring

end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The touching distance exceeds the radius of the parent ball. -/
theorem parent_lt_touching {x y z : K} (hx : 0 < x) (hy : 0 < y) (hz : z ^ 3 = x ^ 3 + y ^ 3) :
    z < x + y := by
  have h := touching_cube hz
  have hpos : 0 < 3 * (x * y) * (x + y) := by positivity
  exact lt_of_pow_lt_pow_left₀ 3 (by positivity) (by linarith)

/-- **One length fixes the touching radius.** Two pairs with the same volume per nucleon have the
same touching distance. -/
theorem scale_from_length {p v m n x y x' y' : K} (hp : 0 < p)
    (hx0 : 0 ≤ x) (hy0 : 0 ≤ y) (hx0' : 0 ≤ x') (hy0' : 0 ≤ y')
    (hx : Saturated p v m x) (hy : Saturated p v n y) (hx' : Saturated p v m x')
    (hy' : Saturated p v n y') : x + y = x' + y' := by
  have key : ∀ {k u u' : K}, 0 ≤ u → 0 ≤ u' → Saturated p v k u → Saturated p v k u' → u = u' := by
    intro k u u' hu hu' h h'
    unfold Saturated at h h'
    have h4 : (4 * p) * (u ^ 3 - u' ^ 3) = 0 := by linear_combination h - h'
    have h3 := (mul_eq_zero.mp h4).resolve_left (by positivity)
    exact (pow_left_inj₀ hu hu' three_ne_zero).mp (sub_eq_zero.mp h3)
  rw [key hx0 hx0' hx hx', key hy0 hy0' hy hy']

/-- **The scale is free without a length.** From one touching pair, every `t > 1` gives another pair
with the same nucleon numbers and a strictly larger touching distance. -/
theorem scale_free {p v m n x y t : K} (hx0 : 0 < x) (hy0 : 0 < y) (ht : 1 < t)
    (hx : Saturated p v m x) (hy : Saturated p v n y) :
    ∃ v' x' y' : K, Saturated p v' m x' ∧ Saturated p v' n y' ∧ x + y < x' + y' :=
  ⟨t ^ 3 * v, t * x, t * y, rescale t hx, rescale t hy, by nlinarith⟩

end Order

end QOU.Nuclear.TouchingRadius
