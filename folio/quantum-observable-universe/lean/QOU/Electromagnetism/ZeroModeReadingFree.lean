/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The Bring zero mode of `1/α` and the two-loop coefficient: readings, not consequences

Audit: `docs/audits/2027-01-02-em-conjectures-drain.md`. Three blocks:
`conj:photon-ir-zero-mode-bring`, `conj:em-coupling-bring-zero-mode`,
`conj:alpha-em-two-loop-bloch-schwinger`.

`π` is a ring element `p`; a density `z` of a count `n` over an area `A` is written as the cleared
relation `z * A = n`, so nothing is divided. `area p g = 4 p (g - 1)` is the Gauss–Bonnet area of a
closed hyperbolic surface of genus `g` (the same formula as `QOU.Archimedean.PhotonIRZeroMode.areaP`).

## Which zero modes are counted (`conj:photon-ir-zero-mode-bring`)

The block reads the infrared correction to `1/α` as the density of harmonic `1`-forms,
`b₁ / Area = 2g / (4π(g-1))`. The surface supplies several zero-mode counts, each canonical:

* `none`: no zero-mode term (the tree coupling of `prop:em-coupling-projection`), count `0`;
* `functions`: harmonic functions, `b₀ = 1` (equal to `b₂` by the Hodge star);
* `oneForms`: harmonic `1`-forms, `b₁ = 2g` (the block's reading);
* `holomorphic`: holomorphic differentials, `g`;
* `allDegrees`: all harmonic forms, `b₀ + b₁ + b₂ = 2g + 2`;
* `euler`: the supertrace, `b₀ - b₁ + b₂ = χ = 2 - 2g`.

Proved:

* `count_injective`: for `g ≥ 2` the six counts are pairwise different integers.
* `density_existsUnique`: when the area is a unit, each reading has exactly one density.
* `densities_differ`: in characteristic `0`, two different readings give two different densities.
* `euler_density_iff`: the supertrace density is `2 p z = -1` for **every** genus (when `2 (g - 1)`
  is a unit): the genus `4` of Bring's surface enters the constant only through the choice of the
  `1`-form sector.
* `surface_product_agree`: the surface reading and the reading on `Σ₄ × S¹` (count `2g + 1 = 9`,
  volume `Area · 2π`) agree only if `16 p = 9`.

## The additive constant is free (`conj:em-coupling-bring-zero-mode`)

At leading order the block reads `1/α = T + z` with `T = q[9][10]` and `z` the zero-mode density,
cleared as `α (T + z) = 1`.

* `constant_of_coupling`: the coupling determines the constant, over any commutative ring.
* `coupling_of_constant`: the constant determines the coupling.
* `coupling_existsUnique`: for every constant `z` with `T + z` a unit there is exactly one coupling.
  So the relation holds in a model for every choice of `z`; nothing in `T` fixes it.
* `zero_mode_reading_free`: in characteristic `0`, two different zero-mode readings give two
  different couplings. The `none` reading is the tree coupling, so the additive term is itself a
  choice, not a consequence of the tree formula.

## The two-loop coefficient is free (`conj:alpha-em-two-loop-bloch-schwinger`)

The cleared two-loop relation is `α (T + α H (1 - h² α) + c α²) = 1`.

* `twoLoop_coeff_unique`: a unit coupling fixes `c`.
* `twoLoop_coeff_existsUnique`: every unit coupling `α` solves the relation for exactly one `c`.
  So the relation alone does not constrain `α` beyond the value of `c`: the conjecture's content is
  the value `c = H Δ / (8π)`, and nothing in `T`, `H`, `h` decides it. The real-variable statement,
  with the window `T α ≤ 1` and existence for every `c ≥ 0`, is on main as
  `QOU.Archimedean.FormCTwoLoopIndependence.independent`; this file gives its ring-first core.

What is **not** proved here: Hodge's theorem (`dim ker Δ₁ = b₁`), Gauss–Bonnet, and the heat-kernel
limit; they enter only through the integers and the area formula, which are cited classical facts.
No measured value enters. `0 sorry`, no new axioms, no `Matrix`, no `LinearMap`, no `classical`.
-/

namespace QOU.Electromagnetism.ZeroModeReadingFree

variable {R : Type*} [CommRing R]

/-! ## Zero-mode counts on a closed surface -/

/-- Gauss–Bonnet area `4 p (g - 1)` of a closed hyperbolic surface of genus `g`, `p` for `π`. -/
def area (p : R) (g : ℕ) : R := 4 * p * ((g : R) - 1)

/-- The zero-mode counts that a reading of the infrared term can use. -/
inductive Reading
  | none
  | functions
  | oneForms
  | holomorphic
  | allDegrees
  | euler
  deriving DecidableEq

/-- The count of each reading on a closed orientable surface of genus `g`. -/
def count : Reading → ℕ → ℤ
  | .none, _ => 0
  | .functions, _ => 1
  | .oneForms, g => 2 * g
  | .holomorphic, g => g
  | .allDegrees, g => 2 * g + 2
  | .euler, g => 2 - 2 * g

/-- At genus `4` the counts are `0, 1, 8, 4, 10, -6`. -/
theorem count_at_four :
    count .none 4 = 0 ∧ count .functions 4 = 1 ∧ count .oneForms 4 = 8 ∧
    count .holomorphic 4 = 4 ∧ count .allDegrees 4 = 10 ∧ count .euler 4 = -6 := by
  simp only [count]; norm_num

/-- **The counts are pairwise different** for every genus `g ≥ 2`. -/
theorem count_injective {g : ℕ} (hg : 2 ≤ g) : Function.Injective (fun r : Reading => count r g) := by
  intro r s h
  cases r <;> cases s <;> simp only [count] at h <;> first | rfl | omega

/-- `z` is the density of reading `r`: `z · Area = count`. -/
def IsDensity (p : R) (g : ℕ) (r : Reading) (z : R) : Prop := z * area p g = (count r g : R)

/-- When the area is a unit, each reading has exactly one density. -/
theorem density_existsUnique {p : R} {g : ℕ} (hA : IsUnit (area p g)) (r : Reading) :
    ∃! z : R, IsDensity p g r z := by
  refine ⟨(count r g : R) * ↑hA.unit⁻¹, ?_, ?_⟩
  · show (count r g : R) * ↑hA.unit⁻¹ * area p g = (count r g : R)
    linear_combination (count r g : R) * hA.val_inv_mul
  · intro w hw
    unfold IsDensity at hw
    linear_combination (↑hA.unit⁻¹ : R) * hw - w * hA.mul_val_inv

/-- One density cannot serve two readings with different counts. -/
theorem count_eq_of_density {p : R} {g : ℕ} {r s : Reading} {z : R}
    (hr : IsDensity p g r z) (hs : IsDensity p g s z) : (count r g : R) = count s g := by
  unfold IsDensity at hr hs
  rw [← hr, ← hs]

/-- **Two readings, two densities.** In characteristic `0`, for `g ≥ 2`, different readings have
    different densities. -/
theorem densities_differ [CharZero R] {p : R} {g : ℕ} (hg : 2 ≤ g) {r s : Reading} (hrs : r ≠ s)
    {z w : R} (hz : IsDensity p g r z) (hw : IsDensity p g s w) : z ≠ w := by
  rintro rfl
  exact hrs (count_injective hg (Int.cast_injective (count_eq_of_density hz hw)))

/-- The block's reading at genus `4`: `z · 12 p = 8`. -/
theorem oneForms_density_at_four {p z : R} :
    IsDensity p 4 .oneForms z ↔ z * (12 * p) = 8 := by
  unfold IsDensity area count
  constructor <;> intro h <;> push_cast at h ⊢ <;> linear_combination h

/-- **The supertrace density does not see the genus.** If `2 (g - 1)` is a unit, the density of
    `χ = 2 - 2g` over `4 p (g - 1)` is the solution of `2 p z = -1`, for every `g`. -/
theorem euler_density_iff {p z : R} {g : ℕ} (hu : IsUnit (2 * ((g : R) - 1))) :
    IsDensity p g .euler z ↔ 2 * p * z = -1 := by
  unfold IsDensity area count
  push_cast
  have key : z * (4 * p * ((g : R) - 1)) - (2 - 2 * (g : R)) =
      (2 * ((g : R) - 1)) * (2 * p * z + 1) := by ring
  constructor
  · intro h
    have h0 : (2 * ((g : R) - 1)) * (2 * p * z + 1) = 0 := by rw [← key, h, sub_self]
    have := (hu.mul_right_eq_zero).mp h0
    linear_combination this
  · intro h
    have h0 : (2 * ((g : R) - 1)) * (2 * p * z + 1) = 0 := by rw [h]; ring
    have := key.trans h0
    linear_combination this

/-- **Surface against `Σ₄ × S¹`.** The surface reading (`z · 12 p = 8`) and the `1`-form reading on
    the product with a circle of length `2p` (count `2g + 1 = 9`, volume `12 p · 2 p`) have a common
    density only if `16 p = 9`. -/
theorem surface_product_agree {p z : R} (hs : z * (12 * p) = 8)
    (hprod : z * (12 * p * (2 * p)) = 9) : 16 * p = 9 := by
  linear_combination hprod - 2 * p * hs

/-! ## The additive constant of `1/α` -/

/-- The cleared leading-order relation `1/α = T + z`. -/
def Additive (T z α : R) : Prop := α * (T + z) = 1

/-- **The coupling determines the constant**, over any commutative ring. -/
theorem constant_of_coupling {T z w α : R} (hz : Additive T z α) (hw : Additive T w α) : z = w := by
  unfold Additive at hz hw
  have hu : IsUnit α := IsUnit.of_mul_eq_one (T + z) hz
  have h0 : α * (z - w) = 0 := by linear_combination hz - hw
  exact sub_eq_zero.mp ((hu.mul_right_eq_zero).mp h0)

/-- **The constant determines the coupling.** -/
theorem coupling_of_constant {T z α β : R} (hα : Additive T z α) (hβ : Additive T z β) : α = β := by
  unfold Additive at hα hβ
  calc α = α * ((T + z) * β) := by rw [mul_comm (T + z) β, hβ, mul_one]
    _ = (α * (T + z)) * β := by ring
    _ = β := by rw [hα, one_mul]

/-- **Every constant is admissible.** For every `z` with `T + z` a unit there is exactly one
    coupling. -/
theorem coupling_existsUnique {T z : R} (hu : IsUnit (T + z)) : ∃! α : R, Additive T z α := by
  refine ⟨↑hu.unit⁻¹, ?_, fun β hβ => ?_⟩
  · exact hu.val_inv_mul
  · have h : Additive T z (↑hu.unit⁻¹ : R) := hu.val_inv_mul
    exact coupling_of_constant hβ h

/-- **The zero-mode reading is free.** In characteristic `0`, for `g ≥ 2`, two different readings
    give two different couplings. With `r = none` this says that the additive term changes the
    tree coupling: it is a choice added to the tree formula, not a consequence of it. -/
theorem zero_mode_reading_free [CharZero R] {p T : R} {g : ℕ} (hg : 2 ≤ g) {r s : Reading}
    (hrs : r ≠ s) {z w α β : R} (hz : IsDensity p g r z) (hw : IsDensity p g s w)
    (hα : Additive T z α) (hβ : Additive T w β) : α ≠ β := by
  rintro rfl
  exact densities_differ hg hrs hz hw (constant_of_coupling hα hβ)

/-! ## The two-loop coefficient -/

/-- The cleared two-loop relation `1/α = T + α H (1 - h² α) + c α²`. -/
def TwoLoop (T H h c α : R) : Prop := α * (T + α * H * (1 - h ^ 2 * α) + c * α ^ 2) = 1

/-- **A unit coupling fixes the coefficient.** -/
theorem twoLoop_coeff_unique {T H h c c' α : R} (hα : IsUnit α) (hc : TwoLoop T H h c α)
    (hc' : TwoLoop T H h c' α) : c = c' := by
  unfold TwoLoop at hc hc'
  have h0 : α ^ 3 * (c - c') = 0 := by linear_combination hc - hc'
  exact sub_eq_zero.mp (((hα.pow 3).mul_right_eq_zero).mp h0)

/-- **Every unit coupling solves the relation for exactly one coefficient.** So the relation does
    not constrain `α` without a value of `c`. -/
theorem twoLoop_coeff_existsUnique {T H h α : R} (hα : IsUnit α) :
    ∃! c : R, TwoLoop T H h c α := by
  refine ⟨(1 - α * T - α ^ 2 * H + α ^ 3 * H * h ^ 2) * (↑hα.unit⁻¹ : R) ^ 3, ?_,
    fun c' hc' => ?_⟩
  · unfold TwoLoop
    have hinv : α ^ 3 * (↑hα.unit⁻¹ : R) ^ 3 = 1 := by
      rw [← mul_pow, hα.mul_val_inv, one_pow]
    linear_combination (1 - α * T - α ^ 2 * H + α ^ 3 * H * h ^ 2) * hinv
  · refine twoLoop_coeff_unique hα hc' ?_
    unfold TwoLoop
    have hinv : α ^ 3 * (↑hα.unit⁻¹ : R) ^ 3 = 1 := by
      rw [← mul_pow, hα.mul_val_inv, one_pow]
    linear_combination (1 - α * T - α ^ 2 * H + α ^ 3 * H * h ^ 2) * hinv

end QOU.Electromagnetism.ZeroModeReadingFree
