import QOU.StandardModel.NucleonCovariantAxial

/-!
# `QOU.StandardModel.NucleonBraidStatistics`: which braid statistics allow a nucleon

Spin and isospin can braid the same way (`σᵢ ⊗ σᵢ`) or oppositely (`σᵢ ⊗ σᵢ⁻¹`), and the nucleon can
be fixed or change sign under every crossing. In the spin-1/2, isospin-1/2 block at generic `q`
only two of the four cases have a solution, each unique up to scale:

* opposite braiding, fixed: the nucleon of `NucleonCovariantAxial` (`mirror_fixed_unique`);
* equal braiding, sign: `u ⊗ w - w ⊗ u` (`same_sign_unique`, `skewState_sign_one`,
  `skewState_sign_two`).

The other two are empty (`same_fixed_eq_zero`, `mirror_sign_eq_zero`). So once the spin-flavour part
is symmetric, as it is when the colour part is totally antisymmetric, opposite braiding is forced.

The second part reads the static couplings of the symmetric nucleon.

* The skew state has axial coupling `-2/([3] - 1)` (`skew_axial_over_charge`), of the wrong sign.
* With each moment read per unit of conserved charge, the moment ratio is
  `(4 [3]² - [3] + 3)/(-(2 [3]² + [3] + 3))`, which is `-3/2` at `q = 1` (`moment_ratio`).
* A quark with probability `p` of being in the component with one unit of orbital spin has its axial
  coupling multiplied by `1 - p [2]²/[3]`. This equals the closure weight `[3]/[2]²` exactly when
  `p [2]⁴ = [3]` (`depletion_iff_orbital_probability`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.NucleonBraidStatistics

open QOU.StandardModel.NucleonCovariantAxial

variable {R : Type*} [CommRing R]

/-- Equal braiding by the second crossing scales the four channels by `q²`, `-1`, `-1`, `q⁻²`. -/
theorem same_two_block (q : Rˣ) (x y z t : R) :
    both (crossTwo q) (crossTwo q) (block q x y z t) =
      block q ((q : R) ^ 2 * x) (-y) (-z) (((q⁻¹ : Rˣ) : R) ^ 2 * t) := by
  have e := q.mul_inv
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [both, crossTwo, block, uVec, wVec, two, skein] <;> grind

/-- Opposite braiding by the second crossing scales the four channels by `1`, `-q²`, `-q⁻²`, `1`. -/
theorem mirror_two_block (q : Rˣ) (x y z t : R) :
    both (crossTwo q) (crossTwoInv q) (block q x y z t) =
      block q x (-(q : R) ^ 2 * y) (-((q⁻¹ : Rˣ) : R) ^ 2 * z) t := by
  have e := q.mul_inv
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [both, crossTwo, crossTwoInv, block, uVec, wVec, two, skein] <;> grind

/-- The channel coordinates of a block vector are determined by it when `[2]` is a unit. -/
theorem block_injective (q : Rˣ) (h2 : IsUnit (two q)) {x y z t x' y' z' t' : R}
    (h : block q x y z t = block q x' y' z' t') : x = x' ∧ y = y' ∧ z = z' ∧ t = t' := by
  have a00 := congrFun (congrFun h 0) 0
  have a01 := congrFun (congrFun h 0) 1
  have a10 := congrFun (congrFun h 1) 0
  have a11 := congrFun (congrFun h 1) 1
  simp only [block, uVec, wVec] at a00 a01 a10 a11
  have hx : x = x' := (h2.mul h2).mul_left_cancel (by linear_combination a00)
  subst hx
  have hy : y = y' := h2.mul_left_cancel (by linear_combination -a01)
  have hz : z = z' := h2.mul_left_cancel (by linear_combination -a10)
  subst hy hz
  exact ⟨rfl, rfl, rfl, by linear_combination a11⟩

/-- Equal braiding fixes no vector of the block, when `2`, `[2]` and `q - q⁻¹` are units. -/
theorem same_fixed_eq_zero (q : Rˣ) (h2 : IsUnit (two q)) (hs : IsUnit (skein q))
    (htwo : IsUnit (2 : R)) (x y z t : R)
    (f : both (crossTwo q) (crossTwo q) (block q x y z t) = block q x y z t) :
    x = 0 ∧ y = 0 ∧ z = 0 ∧ t = 0 := by
  have e := q.mul_inv
  rw [same_two_block] at f
  obtain ⟨hx, hy, hz, ht⟩ := block_injective q h2 f
  refine ⟨?_, ?_, ?_, ?_⟩
  · apply hs.mul_left_cancel
    unfold skein
    linear_combination ((q⁻¹ : Rˣ) : R) * hx - q * x * e
  · exact htwo.mul_left_cancel (by linear_combination -hy)
  · exact htwo.mul_left_cancel (by linear_combination -hz)
  · apply hs.mul_left_cancel
    unfold skein
    linear_combination (-(q : R)) * ht + ((q⁻¹ : Rˣ) : R) * t * e

/-- Opposite braiding changes the sign of no vector of the block, under the same hypotheses. -/
theorem mirror_sign_eq_zero (q : Rˣ) (h2 : IsUnit (two q)) (hs : IsUnit (skein q))
    (htwo : IsUnit (2 : R)) (x y z t : R)
    (f : both (crossTwo q) (crossTwoInv q) (block q x y z t) = block q (-x) (-y) (-z) (-t)) :
    x = 0 ∧ y = 0 ∧ z = 0 ∧ t = 0 := by
  have e := q.mul_inv
  rw [mirror_two_block] at f
  obtain ⟨hx, hy, hz, ht⟩ := block_injective q h2 f
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact htwo.mul_left_cancel (by linear_combination hx)
  · apply hs.mul_left_cancel
    unfold skein
    linear_combination (-((q⁻¹ : Rˣ) : R)) * hy - q * y * e
  · apply hs.mul_left_cancel
    unfold skein
    linear_combination (q : R) * hz + ((q⁻¹ : Rˣ) : R) * z * e
  · exact htwo.mul_left_cancel (by linear_combination ht)

/-- The skew state `u ⊗ w - w ⊗ u`. -/
def skewState (q : Rˣ) : Fin 3 → Fin 3 → R := block q 0 1 (-1) 0

theorem skewState_sign_two (q : Rˣ) :
    both (crossTwo q) (crossTwo q) (skewState q) = block q 0 (-1) 1 0 := by
  rw [skewState, same_two_block]
  simp

theorem skewState_sign_one (q : Rˣ) :
    both (crossOne q) (crossOne q) (skewState q) = block q 0 (-1) 1 0 := by
  have e := q.mul_inv
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [both, crossOne, skewState, block, uVec, wVec, two, skein] <;> grind

/-- **Uniqueness of the skew state.** A block vector that changes sign under both equal braidings is
a multiple of `u ⊗ w - w ⊗ u`. -/
theorem same_sign_unique (q : Rˣ) (h2 : IsUnit (two q)) (x y z t : R)
    (f1 : both (crossOne q) (crossOne q) (block q x y z t) = block q (-x) (-y) (-z) (-t))
    (f2 : both (crossTwo q) (crossTwo q) (block q x y z t) = block q (-x) (-y) (-z) (-t)) :
    x = 0 ∧ t = 0 ∧ z = -y := by
  have e := q.mul_inv
  rw [same_two_block] at f2
  obtain ⟨hx, -, -, ht⟩ := block_injective q h2 f2
  have hx0 : x = 0 := by
    apply h2.mul_left_cancel
    unfold two
    linear_combination ((q⁻¹ : Rˣ) : R) * hx - q * x * e
  have ht0 : t = 0 := by
    apply h2.mul_left_cancel
    unfold two
    linear_combination (q : R) * ht - ((q⁻¹ : Rˣ) : R) * t * e
  subst hx0 ht0
  refine ⟨rfl, rfl, ?_⟩
  have b := congrFun (congrFun f1 1) 1
  simp [both, crossOne, block, uVec, wVec] at b
  have c : (y + z) * (q : R) ^ 2 = 0 := by linear_combination b
  have hq : IsUnit ((q : R) ^ 2) := q.isUnit.pow 2
  have := hq.mul_left_eq_zero.1 c
  linear_combination this

/-- Expectation of `a(spin) b(isospin)` in the skew state, not divided by the norm. -/
def expectSkew (q : Rˣ) (a b : Fin 3 → R) : R := ∑ i, ∑ j, a i * b j * skewState q i j ^ 2

/-- The skew state's axial element over its isospin charge: `g ([3] - 1) = -2`. -/
theorem skew_axial_over_charge (q : Rˣ) (g : R) (h2 : IsUnit (two q))
    (hg : g * (expectSkew q (fun _ => 1) (zFirst q) * (q⁻¹ : Rˣ)) =
      expectSkew q (zFirst q) (zFirst q)) : g * (three q - 1) = -2 := by
  have e := q.mul_inv
  have hA : expectSkew q (zFirst q) (zFirst q) = -2 * two q ^ 2 := by
    simp [expectSkew, zFirst, skewState, block, uVec, wVec, two, Fin.sum_univ_three]
    grind
  have hC : expectSkew q (fun _ => 1) (zFirst q) = q * (two q ^ 2 * (three q - 1)) := by
    simp [expectSkew, zFirst, skewState, block, uVec, wVec, two, three, Fin.sum_univ_three]
    grind
  rw [hA, hC] at hg
  apply (h2.pow 2).mul_left_cancel
  linear_combination hg - g * two q ^ 2 * (three q - 1) * e

/-- **Moment ratio.** With the isoscalar moment `1/6` and the isovector moment `±g/2` read per unit
charge, `r (1 - 3 g) = 1 + 3 g`. For the nucleon's `g` this is a function of `[3]` alone. -/
theorem moment_ratio (t g r : R) (hg : g * (t * (t - 1)) = t ^ 2 + 1)
    (hr : r * (1 - 3 * g) = 1 + 3 * g) :
    r * (-(2 * t ^ 2 + t + 3)) = 4 * t ^ 2 - t + 3 := by
  linear_combination (t * (t - 1)) * hr + 3 * (r + 1) * hg

/-- **Depletion as an orbital probability.** Let a quark have probability `p` of being in the
component where its spin is coupled to one unit of orbital spin, whose axial element is `-1/[3]` of
the free one. Its axial coupling is then `d` with `d [3] = (1 - p) [3] - p`, and `d` is the closure
weight `[3]/[2]²` iff `p [2]⁴ = [3]`. -/
theorem depletion_iff_orbital_probability (q : Rˣ) (p d : R)
    (h3 : IsUnit (three q)) (hd : d * three q = (1 - p) * three q - p) :
    d * two q ^ 2 = three q ↔ p * two q ^ 4 = three q := by
  have ht : two q ^ 2 = three q + 1 := two_sq q
  have ht4 : two q ^ 4 = (three q + 1) ^ 2 := by rw [← ht]; ring
  rw [ht, ht4]
  constructor
  · intro h
    linear_combination (three q + 1) * hd - three q * h
  · intro h
    apply h3.mul_left_cancel
    linear_combination (three q + 1) * hd - h

end QOU.StandardModel.NucleonBraidStatistics
