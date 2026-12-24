import Mathlib.Tactic

/-!
# QOU.StandardModel.BondWordFermiChannel: the cup–cap bond word is the Fermi pair channel

The bond word between two nucleons is the Temperley–Lieb cup–cap `e = q − σ` (owner card
2026-12-07, option D; `QOU.Nuclear.BondWordOptions`). Named choice N36 puts every matter strand
pair in the `−q⁻¹` channel of the crossing (`prop:hecke-sign-channel-is-fermi`).

This file proves, in any ring `A` that is an algebra over a commutative ring `R` with a unit `q`,
for an element `e` with `e² = [2] e`, `[2] = q + q⁻¹`, and `σ = q − e`:

* `sigma_mul_e`: `σ e = −q⁻¹ e`, so the image of `e` lies in the `−q⁻¹` channel;
* `e_mul_of_fermi`: if `σ x = −q⁻¹ x` then `e x = [2] x`, so every vector of the `−q⁻¹` channel
  is in the image of `e`;
* `fermi_idempotent`: when `c [2] = 1`, `p = c e` is idempotent and `σ p = −q⁻¹ p`.

So the cup–cap is, up to the scalar `[2]`, the projector onto the channel N36 assigns to a matter
pair. Read with N36 for the two strands that the bond joins, the bond word is forced up to scale.
This is a Reading of option D, not a new choice. No numerical value of `q` enters.

Ref: [leitner2026] `prop:hecke-sign-channel-is-fermi`, `def:temperley-lieb`; Kassel–Turaev,
*Braid Groups*, §4.1 (the Temperley–Lieb quotient of the Hecke algebra).
-/

set_option autoImplicit false

namespace QOU.StandardModel.BondWordFermiChannel

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable (q : Rˣ) (e : A)

/-- `[2] = q + q⁻¹`. -/
def two : R := (q : R) + ((q⁻¹ : Rˣ) : R)

/-- The crossing `σ = q − e`. -/
def sigma : A := (q : R) • (1 : A) - e

theorem sigma_mul_e (he : e * e = two q • e) :
    sigma q e * e = -(((q⁻¹ : Rˣ) : R) • e) := by
  simp only [sigma, two] at he ⊢
  rw [sub_mul, he, smul_mul_assoc, one_mul, add_smul]
  abel

theorem e_mul_of_fermi (x : A) (hx : sigma q e * x = -(((q⁻¹ : Rˣ) : R) • x)) :
    e * x = two q • x := by
  simp only [sigma, two] at hx ⊢
  rw [sub_mul, smul_mul_assoc, one_mul] at hx
  rw [add_smul]
  have : e * x = (q : R) • x - (-(((q⁻¹ : Rˣ) : R) • x)) := by rw [← hx]; abel
  rw [this]; abel

theorem fermi_idempotent (he : e * e = two q • e) (c : R) (hc : c * two q = 1) :
    (c • e) * (c • e) = c • e ∧ sigma q e * (c • e) = -(((q⁻¹ : Rˣ) : R) • (c • e)) := by
  constructor
  · rw [smul_mul_smul_comm, he, smul_smul, mul_assoc, hc, mul_one]
  · rw [mul_smul_comm, sigma_mul_e q e he, smul_neg, smul_comm]

end QOU.StandardModel.BondWordFermiChannel
