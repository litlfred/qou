/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Electromagnetism.ZeroModeReadingFree

set_option autoImplicit false

/-!
# The constant `2/(3π)` in `1/α`: four candidate rules, none picks the reading

Audit: `docs/audits/2027-01-02-alpha-two-over-three-pi.md`. Block: the leading-order clause of
`def:em-coupling-form-b-additive` (`def:em-coupling-bring-zero-mode`) and its reading
`rem:photon-ir-zero-mode-bring`.

`QOU.Electromagnetism.ZeroModeReadingFree` lists six zero-mode readings of a closed surface
(`none`, `functions`, `oneForms`, `holomorphic`, `allDegrees`, `euler`) and proves that they give six
different couplings. This file asks whether one of four rules of the model picks `oneForms`
without data, and proves that none does.

`π` is a ring element `p`; a density `z` of a count `n` over an area `A` is the cleared relation
`z * A = n`; a rational coefficient is cleared too (`b = 4/3 · S` is `3 b = 4 S`). Nothing is divided.

## The rules

* **(a) The Form B definition itself.** Form B and Form C read `1/α = T + z + α H (1 - h² α) + c α²`.
  `formBC_constant_of_coupling`: the coupling fixes `z`; `formBC_reading_free`: in characteristic `0`
  two readings give two couplings, for every `T`, `H`, `h`, `c` (Form B is `c = 0`, Form C is
  `c = c₂`). So the rest of the definition does not fix `z`: the definition *states* the reading.
* **(b) The one-loop β coefficient.** The QED constant is `z = b L / (2π)` with `b = (4/3) S`,
  `S = Σ Q²` over Dirac fermions (colours counted) and `L` the logarithm of a ratio of two scales.
  `beta_density_iff`: at genus `4`, `z` is the density of reading `r` iff `8 S L = count r 4`.
  `beta_oneForms_iff`: the block's reading iff `8 (S L - 1) = 0`. `beta_readings_differ`: different
  readings need different `L`. `beta_every_reading`: with `S = 8` (the charged content of three
  generations), every reading is reached by one `L` (`64 L = count r 4`). So the β coefficient turns
  the choice of reading into the choice of `L`, which no axiom fixes.
* **(c) `a₀ = 1/(4π)`.** `a0_density_iff`: with `a₀ · 4p = 1`, `z` is the density of `r` iff
  `z (g - 1) = a₀ · count r g`. `a₀` multiplies every reading alike, so it fixes the normalisation
  and not the count.
* **(d) The Reeb circle.** `bundle_surface_agree`: a density over a circle bundle of fibre length
  `2p` agrees with a density over the base only if the bundle count is `2p` times the base count.
  `reeb_trivial_agree` (`b₁ = 2g + 1 = 9`) needs `16 p = 9`; `reeb_nontrivial_agree` (non-zero Euler
  class, `b₁ = 2g = 8`) needs `8 (2p - 1) = 0`. So the Reeb circle gives other numbers; it does not
  pick the surface reading.

## Free over any premise

`reading_free_over`: whatever proposition `P` the axioms are, `P` holds together with each of two
readings, and the two couplings differ. So no rule that does not mention the zero-mode count picks it.

What is **not** proved: Hodge's theorem, Gauss–Bonnet, the QED one-loop coefficient and the
topology of circle bundles; they enter only through the integers and the formulas above, which
are cited classical facts. No measured value enters. `0 sorry`, no new axioms, no `Matrix`, no
`LinearMap`, no `classical`, no fraction.
-/

namespace QOU.Electromagnetism.TwoOverThreePiRules

open QOU.Electromagnetism.ZeroModeReadingFree

variable {R : Type*} [CommRing R]

/-- The Gauss–Bonnet area at genus `4` is `12 p`. -/
theorem area_four (p : R) : area p 4 = 12 * p := by
  unfold area; push_cast; ring

/-! ## (a) Form B and Form C with a zero-mode constant `z` -/

/-- The cleared relation `1/α = T + z + α H (1 - h² α) + c α²` (Form B: `c = 0`; Form C: `c = c₂`). -/
def FormBC (T z H h c α : R) : Prop :=
  α * (T + z + α * H * (1 - h ^ 2 * α) + c * α ^ 2) = 1

/-- **The coupling fixes the zero-mode constant**, for every `T`, `H`, `h`, `c`. -/
theorem formBC_constant_of_coupling {T z w H h c α : R} (hz : FormBC T z H h c α)
    (hw : FormBC T w H h c α) : z = w := by
  unfold FormBC at hz hw
  have hu : IsUnit α := IsUnit.of_mul_eq_one _ hz
  have h0 : α * (z - w) = 0 := by linear_combination hz - hw
  exact sub_eq_zero.mp ((hu.mul_right_eq_zero).mp h0)

/-- **Two readings, two couplings, in Form B and in Form C.** In characteristic `0`, for genus
    `g ≥ 2`, two different zero-mode readings give two different solutions of the same relation. -/
theorem formBC_reading_free [CharZero R] {p T H h c : R} {g : ℕ} (hg : 2 ≤ g) {r s : Reading}
    (hrs : r ≠ s) {z w α β : R} (hz : IsDensity p g r z) (hw : IsDensity p g s w)
    (hα : FormBC T z H h c α) (hβ : FormBC T w H h c β) : α ≠ β := by
  rintro rfl
  exact densities_differ hg hrs hz hw (formBC_constant_of_coupling hα hβ)

/-! ## (b) The one-loop β coefficient -/

/-- The constant that a one-loop running supplies: `z = b L / (2π)`, cleared. -/
def BetaConstant (b L p z : R) : Prop := z * (2 * p) = b * L

/-- The one-loop coefficient of Dirac fermions: `b = (4/3) S`, `S = Σ Q²`, cleared. -/
def DiracBeta (S b : R) : Prop := 3 * b = 4 * S

/-- At genus `4` a β constant has `z · Area = 8 S L`. -/
theorem beta_times_area {b L p z S : R} (hz : BetaConstant b L p z) (hb : DiracBeta S b) :
    z * area p 4 = 8 * S * L := by
  unfold BetaConstant at hz
  unfold DiracBeta at hb
  rw [area_four]
  linear_combination 6 * hz + 2 * L * hb

/-- **The β constant is the density of reading `r` iff `8 S L = count r 4`.** -/
theorem beta_density_iff {b L p z S : R} (hz : BetaConstant b L p z) (hb : DiracBeta S b)
    (r : Reading) : IsDensity p 4 r z ↔ 8 * S * L = (count r 4 : R) := by
  unfold IsDensity
  rw [beta_times_area hz hb]

/-- **The block's reading needs `S L = 1`** (up to the factor `8`). -/
theorem beta_oneForms_iff {b L p z S : R} (hz : BetaConstant b L p z) (hb : DiracBeta S b) :
    IsDensity p 4 .oneForms z ↔ 8 * (S * L - 1) = 0 := by
  rw [beta_density_iff hz hb]
  simp only [count]
  push_cast
  constructor <;> intro h <;> linear_combination h

/-- **Different readings need different logarithms.** -/
theorem beta_readings_differ [CharZero R] {S L L' : R} {r s : Reading} (hrs : r ≠ s)
    (hr : 8 * S * L = (count r 4 : R)) (hs : 8 * S * L' = (count s 4 : R)) : L ≠ L' := by
  rintro rfl
  exact hrs (count_injective (by norm_num) (Int.cast_injective (hr.symm.trans hs)))

/-- **Every reading is reached by one logarithm.** With `S = 8` and `64` a unit, `L = count r 4 / 64`
    makes the β constant the density of reading `r`. -/
theorem beta_every_reading {u : R} (hu : 64 * u = 1) (r : Reading) :
    8 * 8 * ((count r 4 : R) * u) = (count r 4 : R) := by
  linear_combination (count r 4 : R) * hu

/-! ## (c) The period share `a₀ = 1/(4π)` -/

/-- **`a₀` multiplies every reading alike.** With `a₀ · 4p = 1`, `z` is the density of `r` iff
    `z (g - 1) = a₀ · count r g`. -/
theorem a0_density_iff {a0 p z : R} {g : ℕ} (ha : a0 * (4 * p) = 1) (r : Reading) :
    IsDensity p g r z ↔ z * ((g : R) - 1) = a0 * (count r g : R) := by
  unfold IsDensity area
  constructor
  · intro h
    linear_combination a0 * h - z * ((g : R) - 1) * ha
  · intro h
    linear_combination (4 * p) * h + (count r g : R) * ha

/-- At genus `4`: `3 z = a₀ · count r 4`. -/
theorem a0_density_four {a0 p z : R} (ha : a0 * (4 * p) = 1) (r : Reading) :
    IsDensity p 4 r z ↔ z * 3 = a0 * (count r 4 : R) := by
  rw [a0_density_iff ha r]
  push_cast
  constructor <;> intro h <;> linear_combination h

/-! ## (d) The Reeb circle -/

/-- **Bundle against base.** A density over a circle bundle with fibre length `2p` and a density
    over the base agree only if the bundle count is `2p` times the base count. -/
theorem bundle_surface_agree {A p z n m : R} (hs : z * A = n) (hb : z * (A * (2 * p)) = m) :
    m = 2 * p * n := by
  rw [← hb, ← hs]; ring

/-- Product bundle (`b₁ = 2g + 1 = 9`) against the surface reading: only if `16 p = 9`. -/
theorem reeb_trivial_agree {p z : R} (hs : z * (12 * p) = 8) (hb : z * (12 * p * (2 * p)) = 9) :
    16 * p = 9 := by
  have := bundle_surface_agree hs hb
  linear_combination -this

/-- Bundle with non-zero Euler class (`b₁ = 2g = 8`) against the surface reading: only if
    `8 (2p - 1) = 0`. -/
theorem reeb_nontrivial_agree {p z : R} (hs : z * (12 * p) = 8)
    (hb : z * (12 * p * (2 * p)) = 8) : 8 * (2 * p - 1) = 0 := by
  have := bundle_surface_agree hs hb
  linear_combination -this

/-! ## Free over any premise -/

/-- **Each reading has a model.** If the area is a unit and `T + z` is a unit for the density `z`
    of reading `r`, there is a coupling, together with any true proposition `P`. -/
theorem reading_model (P : Prop) (hP : P) {p T : R} {g : ℕ} (hA : IsUnit (area p g))
    (r : Reading) (hT : ∀ z : R, IsDensity p g r z → IsUnit (T + z)) :
    P ∧ ∃ z α : R, IsDensity p g r z ∧ Additive T z α := by
  obtain ⟨z, hz, -⟩ := density_existsUnique hA r
  obtain ⟨α, hα, -⟩ := coupling_existsUnique (hT z hz)
  exact ⟨hP, z, α, hz, hα⟩

/-- **The reading is free over any premise.** Whatever proposition `P` holds, two different
    readings give two different couplings. -/
theorem reading_free_over [CharZero R] (P : Prop) (hP : P) {p T : R} {g : ℕ} (hg : 2 ≤ g)
    {r s : Reading} (hrs : r ≠ s) {z w α β : R} (hz : IsDensity p g r z) (hw : IsDensity p g s w)
    (hα : Additive T z α) (hβ : Additive T w β) : P ∧ α ≠ β :=
  ⟨hP, zero_mode_reading_free hg hrs hz hw hα hβ⟩

end QOU.Electromagnetism.TwoOverThreePiRules
