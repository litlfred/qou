import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# The pressure balance of a bag leaves its radius free

A bag of wall radius `r` and mass `M` with volume pressure has energy `Ω / r + v * r ^ 3`, where
`v` stands for `(4π/3) B` and `Ω` collects every term that scales as `1 / r`. For three massless
quarks in the lowest cavity mode `x`, `Ω = 3 * x - Z`, where `Z` collects the zero-point,
centre-of-mass and gluon-exchange terms. Cleared of denominators:

* energy: `M * r = Ω + v * r ^ 4`;
* stationarity in `r`: `Ω = 3 * v * r ^ 4`.

Results, over commutative rings and strictly ordered commutative rings:

* `BagBalance.mass_mul_radius`: `3 * (M * r) = 4 * (3 * x - Z)`, whatever the pressure is;
* `BagBalance.bare_mass_mul_radius`: with `Z = 0`, `M * r = 4 * x`;
* `BagBalance.bare_radius_ne`: with `Z = 0`, `x > 1` and `g ≤ 1`, never `M * r = 4 * g`;
* `BagBalance.bare_rms_ne`: the same for an rms radius `s = ρ * r` with `1 < ρ * x`;
* `BagBalance.offset_of_radius`: `M * r = 4 * g` holds exactly when `Z = 3 * x - 3 * g`;
* `bag_radius_not_function`: no function of the mass and the mode number gives the radius;
* `BagBalance.packing_iff`: bags of diameter at most `3/2` pion lengths need
  `16 * m * (3 * x - Z) ≤ 9 * M`.

The bag energy is a hypothesis taken from the bag model. No measured value enters.
-/

namespace QOU.Nuclear.BagRadiusUndetermined

/-- Energy and stationarity of a bag of wall radius `r`, cleared of denominators. -/
structure BagBalance {R : Type*} [CommRing R] (M r x Z v : R) : Prop where
  /-- total energy times the radius -/
  energy : M * r = (3 * x - Z) + v * r ^ 4
  /-- the energy is stationary in the radius -/
  stationary : 3 * x - Z = 3 * (v * r ^ 4)

section Ring

variable {R : Type*} [CommRing R] {M r x Z v : R}

/-- The pressure drops out: mass times radius is fixed by the `1 / r` terms alone. -/
theorem BagBalance.mass_mul_radius (h : BagBalance M r x Z v) :
    3 * (M * r) = 4 * (3 * x - Z) := by
  linear_combination 3 * h.energy - h.stationary

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {M r x Z v : R}

/-- With no offset the mode number fixes mass times radius. -/
theorem BagBalance.bare_mass_mul_radius (h : BagBalance M r x 0 v) : M * r = 4 * x := by
  have := h.mass_mul_radius
  linarith

/-- With no offset, a mode number above `1` excludes every wall radius `4 * g / M`, `g ≤ 1`. -/
theorem BagBalance.bare_radius_ne (h : BagBalance M r x 0 v) (hx : 1 < x) {g : R} (hg : g ≤ 1) :
    M * r ≠ 4 * g := by
  intro hr
  have := h.bare_mass_mul_radius
  linarith

/-- The same when `4 * g / M` is the rms radius `s = ρ * r` in place of the wall radius. -/
theorem BagBalance.bare_rms_ne (h : BagBalance M r x 0 v) {ρ s : R} (hs : s = ρ * r)
    (hx : 1 < ρ * x) {g : R} (hg : g ≤ 1) : M * s ≠ 4 * g := by
  intro hr
  have h1 : M * s = 4 * (ρ * x) := by
    rw [hs]; linear_combination ρ * h.bare_mass_mul_radius
  linarith

/-- A wall radius `4 * g / M` is the same statement as one value of the offset. -/
theorem BagBalance.offset_of_radius (h : BagBalance M r x Z v) (g : R) :
    M * r = 4 * g ↔ Z = 3 * x - 3 * g := by
  have := h.mass_mul_radius
  constructor <;> intro h' <;> linarith

/-- The mass and the mode number do not determine the radius: two balanced bags with a positive
pressure, a non-negative offset and the same mass and mode number have different radii. -/
theorem bag_radius_not_function :
    ¬ ∃ φ : R → R → R, ∀ M r x Z v : R,
      0 < r → 0 < v → 0 ≤ Z → BagBalance M r x Z v → r = φ M x := by
  rintro ⟨φ, hφ⟩
  have h1 := hφ 32 1 16 24 8 one_pos (by norm_num) (by norm_num) ⟨by norm_num, by norm_num⟩
  have h2 := hφ 32 2 16 0 1 two_pos one_pos le_rfl ⟨by norm_num, by norm_num⟩
  have h3 : (1 : R) = 2 := h1.trans h2.symm
  exact absurd h3 (by norm_num)

/-- Close packing at the spacing `3/2` pion lengths (`4 * m * r ≤ 3`, with `m` the pion mass) is a
bound on the offset. -/
theorem BagBalance.packing_iff (h : BagBalance M r x Z v) {m : R} (hM : 0 < M) :
    4 * (m * r) ≤ 3 ↔ 16 * (m * (3 * x - Z)) ≤ 9 * M := by
  have h1 : 3 * M * (4 * (m * r)) = 16 * (m * (3 * x - Z)) := by
    linear_combination 4 * m * h.mass_mul_radius
  have h2 : 3 * M * 3 = 9 * M := by ring
  rw [← h1, ← h2]
  exact (mul_le_mul_iff_right₀ (by linarith)).symm

end Ordered

end QOU.Nuclear.BagRadiusUndetermined
