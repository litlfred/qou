import MathlibExt.TileIntegral.Regions
import Mathlib.Algebra.BigOperators.Fin

/-!
# The Reidemeister moves on the region equations

Each move replaces a piece of a diagram. A region outside the piece has the same factor before and after the move, so
its equation does not change, and the equation of a new region holds too.

* First move (`kink`): the new region has the value `2 w_b - w_l`.
* Second move (`bigon_iff`, `bigon_side`, `bigon_ends`): the equation of the new region says that the two regions which
  the move joins have the same value. This equation does not fix the value of the new region; the equation of one end does.
* Third move (`triangle_before`, `triangle`): the value `Y` of the new triangle is `d² Y = …`, with `d = w_l - X` and `X`
  the value of the old one. The reason is `triangle_core`: the six four-term differences satisfy
  `x₁ x₃ = -(L - X)² x₂`, `y₁ y₃ = -(R - Y)² y₂`, `x₁ y₁ = -(B₁ - B₂)² x₂`, `x₃ y₃ = -(T₁ - T₂)² x₂` and `x₂ = y₂`.
* `kink_shape`: what the shapes of the tiles do. In the first move they are `1 - v`, `1 + v` and
  `1 / (1 - v²)`, which is the duplication relation of the dilogarithm. In the second they come in pairs `z`, `1 / z`.

The third move is done for three crossings of sign `1`. That this one, with all moves of the first two kinds, gives the
others is [polyak2010].

-- Ref: [cho-murakami2015] Cho, Murakami, Reidemeister transformations of the potential function and the solution, arXiv:1509.02378.
-- Ref: [polyak2010] Polyak, Minimal generating sets of Reidemeister moves, Quantum Topology 1 (2010) 399-411.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral

variable {R : Type*} [CommRing R]

/-! ## First move -/

/-- **First move.** A curl has one crossing, whose lower and upper region are the same. With the value `2 w_b - w_l` in
the new region, the equation of the new region holds and the factors of the other two are one. -/
theorem kink (b l : R) (s : ℤˣ) (r : Fin 3) :
    (⟨0, 1, 0, 2, s⟩ : Crossing (Fin 3)).regNum ![b, 2 * b - l, l] r =
      (⟨0, 1, 0, 2, s⟩ : Crossing (Fin 3)).regDen ![b, 2 * b - l, l] r := by
  rcases Int.units_eq_one_or s with rfl | rfl <;> fin_cases r <;>
    simp [Crossing.regNum, Crossing.regDen, Crossing.upper, Crossing.lower, Crossing.xx] <;> ring

/-- The new region of a curl must have this value, if it differs from the other ones by units. -/
theorem kink_unique {b l g : R} (hg : IsUnit g) (h : (b - g) * (g - b) = l * g - b * b) : g = 2 * b - l :=
  hg.mul_left_cancel (by linear_combination -h)

/-! ## Second move -/

/-- Two crossings of opposite signs, one above the other. Regions: `0` below, `1` right, `2` the bigon, `3` left, `4`
above. -/
def bigon : Fin 2 → Crossing (Fin 5) := ![⟨0, 1, 2, 3, 1⟩, ⟨2, 1, 4, 3, -1⟩]

@[simp] theorem bigon_zero : bigon 0 = ⟨0, 1, 2, 3, 1⟩ := rfl
@[simp] theorem bigon_one : bigon 1 = ⟨2, 1, 4, 3, -1⟩ := rfl

/-- **Second move**: the equation of the bigon says that the regions below and above have the same value. -/
theorem bigon_iff {w : Fin 5 → R} (h2 : IsUnit (w 2)) (h3 : IsUnit (w 3 - w 2)) (h1 : IsUnit (w 1 - w 2)) :
    ∏ x, (bigon x).regNum w 2 = ∏ x, (bigon x).regDen w 2 ↔ w 0 = w 4 := by
  simp only [Fin.prod_univ_two]
  simp [bigon, Crossing.regNum, Crossing.regDen, Crossing.upper, Crossing.lower, Crossing.xx]
  constructor
  · intro h
    have hu := (h3.mul h1).mul h2
    have := hu.mul_left_cancel (b := w 4 - w 0) (c := 0) (by linear_combination h)
    linear_combination -this
  · intro h; rw [h]; ring

/-- The regions on the two sides do not see the second move. -/
theorem bigon_side {w : Fin 5 → R} (h : w 0 = w 4) :
    ∏ x, (bigon x).regNum w 1 = ∏ x, (bigon x).regDen w 1 ∧ ∏ x, (bigon x).regNum w 3 = ∏ x, (bigon x).regDen w 3 := by
  simp only [Fin.prod_univ_two]
  simp [bigon, Crossing.regNum, Crossing.regDen, Crossing.upper, Crossing.lower, Crossing.xx, h]
  constructor <;> ring

/-- The regions below and above are one region after the move, and together they have the factor one. -/
theorem bigon_ends {w : Fin 5 → R} (h : w 0 = w 4) :
    (∏ x, (bigon x).regNum w 0) * ∏ x, (bigon x).regNum w 4 =
      (∏ x, (bigon x).regDen w 0) * ∏ x, (bigon x).regDen w 4 := by
  simp only [Fin.prod_univ_two]
  simp [bigon, Crossing.regNum, Crossing.regDen, Crossing.upper, Crossing.lower, Crossing.xx, h]
  ring

/-! ## Third move -/

section Triangle

/-- The regions of the third move: `L`, `B₁`, `B₂`, `R`, `T₁`, `T₂` outside, and the triangles `X` before and `Y` after. -/
def outside (L B₁ B₂ G T₁ T₂ X Y : R) : Fin 8 → R := ![L, B₁, B₂, G, T₁, T₂, X, Y]

/-- The word `σ₁ σ₂ σ₁`. -/
def before : Fin 3 → Crossing (Fin 8) := ![⟨1, 2, 6, 0, 1⟩, ⟨2, 3, 5, 6, 1⟩, ⟨6, 5, 4, 0, 1⟩]

/-- The word `σ₂ σ₁ σ₂`. -/
def after : Fin 3 → Crossing (Fin 8) := ![⟨2, 3, 7, 1, 1⟩, ⟨1, 7, 4, 0, 1⟩, ⟨7, 3, 5, 4, 1⟩]

variable {L B₁ B₂ G T₁ T₂ X Y : R}

/-- The equation of the triangle before the move, solved for the region on the right. -/
theorem triangle_before (hX : IsUnit X) (h1 : IsUnit (B₂ - X)) (h2 : IsUnit (X - T₂)) :
    ∏ x, (before x).regNum (outside L B₁ B₂ G T₁ T₂ X Y) 6 = ∏ x, (before x).regDen (outside L B₁ B₂ G T₁ T₂ X Y) 6 ↔
      G * (L - X) ^ 2 = B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X := by
  simp only [Fin.prod_univ_three]
  simp [before, outside, Crossing.regNum, Crossing.regDen, Crossing.upper, Crossing.lower, Crossing.xx]
  constructor
  · intro h
    exact ((h1.mul h2).mul hX).mul_left_cancel (by linear_combination h)
  · intro h; linear_combination (B₂ - X) * (X - T₂) * X * h

/-- The relations between the four-term differences before and after the move. -/
theorem triangle_core (hd : IsUnit (L - X)) (hx : IsUnit (X * G - T₂ * B₂))
    (hG : G * (L - X) ^ 2 = B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X)
    (hY : Y * (L - X) ^ 2 = B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X) :
    (L * B₂ - X * B₁) * (L * T₂ - T₁ * X) + (L - X) ^ 2 * (X * G - T₂ * B₂) = 0 ∧
    L * Y - T₁ * B₁ = X * G - T₂ * B₂ ∧
    (L * B₂ - X * B₁) * (B₁ * G - Y * B₂) + (B₁ - B₂) ^ 2 * (X * G - T₂ * B₂) = 0 ∧
    (L * T₂ - T₁ * X) * (T₁ * G - T₂ * Y) + (T₁ - T₂) ^ 2 * (X * G - T₂ * B₂) = 0 ∧
    (B₁ * G - Y * B₂) * (T₁ * G - T₂ * Y) + (G - Y) ^ 2 * (X * G - T₂ * B₂) = 0 := by
  have hd2 := hd.pow 2
  have H : (L * B₂ - X * B₁) * (L * T₂ - T₁ * X) + (L - X) ^ 2 * (X * G - T₂ * B₂) = 0 := by linear_combination X * hG
  have K : L * Y - T₁ * B₁ = X * G - T₂ * B₂ := hd2.mul_left_cancel (by linear_combination L * hY - X * hG)
  have B : (L * B₂ - X * B₁) * (B₁ * G - Y * B₂) + (B₁ - B₂) ^ 2 * (X * G - T₂ * B₂) = 0 :=
    hd2.mul_left_cancel (by
      linear_combination B₂ * (B₁ * L - 2 * B₁ * X + B₂ * X) * hG + B₂ * (B₁ * X - B₂ * L) * hY)
  have T : (L * T₂ - T₁ * X) * (T₁ * G - T₂ * Y) + (T₁ - T₂) ^ 2 * (X * G - T₂ * B₂) = 0 :=
    hd2.mul_left_cancel (by
      linear_combination T₂ * (L * T₁ - 2 * T₁ * X + T₂ * X) * hG - T₂ * (L * T₂ - T₁ * X) * hY)
  have D : (G - Y) * (L - X) = -((B₁ - B₂) * (T₁ - T₂)) := hd.mul_left_cancel (by linear_combination hG - hY)
  refine ⟨H, K, B, T, (hd2.mul hx).mul_left_cancel ?_⟩
  linear_combination (-(B₁ * G - Y * B₂) * (T₁ * G - T₂ * Y)) * (-H) +
    (-(L * T₂ - T₁ * X) * (T₁ * G - T₂ * Y)) * B + ((B₁ - B₂) ^ 2 * (X * G - T₂ * B₂)) * T +
    (X * G - T₂ * B₂) ^ 2 * ((G - Y) * (L - X) - (B₁ - B₂) * (T₁ - T₂)) * D

/-- **Third move.** The factor of every region outside is the same before and after, and the equation of the new triangle
holds. -/
theorem triangle (hd : IsUnit (L - X)) (hx : IsUnit (X * G - T₂ * B₂))
    (hG : G * (L - X) ^ 2 = B₁ * L * T₂ - B₁ * T₁ * X + B₂ * L * T₁ - 2 * B₂ * L * T₂ + B₂ * T₂ * X)
    (hY : Y * (L - X) ^ 2 = B₁ * L * T₁ - 2 * B₁ * T₁ * X + B₁ * T₂ * X - B₂ * L * T₂ + B₂ * T₁ * X) (r : Fin 8) :
    (∏ x, (before x).regNum (outside L B₁ B₂ G T₁ T₂ X Y) r) * ∏ x, (after x).regDen (outside L B₁ B₂ G T₁ T₂ X Y) r =
      (∏ x, (before x).regDen (outside L B₁ B₂ G T₁ T₂ X Y) r) *
        ∏ x, (after x).regNum (outside L B₁ B₂ G T₁ T₂ X Y) r := by
  obtain ⟨H, K, B, T, S⟩ := triangle_core hd hx hG hY
  simp only [Fin.prod_univ_three]
  fin_cases r <;>
    simp [before, after, outside, Crossing.regNum, Crossing.regDen, Crossing.upper, Crossing.lower, Crossing.xx]
  · linear_combination (-(B₁ - L) * (L - T₁)) * (H + (L - X) ^ 2 * K)
  · linear_combination (B₁ - Y) * (B₁ - L) * (B - (B₁ - B₂) ^ 2 * (-K))
  · linear_combination (-(B₂ - X) * (B₂ - G)) * B
  · linear_combination (B₂ - G) * (G - T₂) * S
  · linear_combination (L - T₁) * (Y - T₁) * (T + (T₁ - T₂) ^ 2 * K)
  · linear_combination (-(X - T₂) * (G - T₂)) * T
  · linear_combination (B₂ - X) * (X - T₂) * H
  · linear_combination (-(B₁ - Y) * (Y - T₁)) * (S + (G - Y) ^ 2 * K)

end Triangle

/-! ## The shapes -/

/-- In the first move, with `v = (b - l) / b`, the shapes are `1 - v`, `1 + v` and the inverse of `1 - v²`. -/
theorem kink_shape {b l v : R} (h : b * v = b - l) :
    l = b * (1 - v) ∧ 2 * b - l = b * (1 + v) ∧ l * (2 * b - l) = b * b * (1 - v ^ 2) := by
  refine ⟨by linear_combination h, by linear_combination -h, ?_⟩
  linear_combination (-(l - b) + b * v) * h

end MathlibExt.TileIntegral
