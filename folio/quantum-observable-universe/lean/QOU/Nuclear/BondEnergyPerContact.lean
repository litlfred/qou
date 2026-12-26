/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module

/-!
# From the bond to an energy: what total isospin and two sharing bonds allow

Part 1. `E n b` is the energy of a group of strands of total isospin `n / 2` on spinor branch `b`, on a fixed level. A nucleon has
isospin `1/2`. The binding of `A` nucleons is `A * E 1 b - E n b`. No scale, sign or clock momentum is assumed.

* `binding_zero`: at isospin zero the binding is `A` times one number.
* `per_contact_impossible`: if two nucleons with one contact and four with six contacts both have isospin zero, and each contact
  gives `ε`, then `4 * ε = 0`.
* `ratio_forced`: the same for any ratio `r` of the two bindings; only `r = 2` is possible.
* `per_contact_impossible_levels`: what contact counting would need when the energy depends on a level and a branch only.
* `all_pairs_touch`: to leading order at `q = 1`, keeping only touching pairs changes nothing up to four nucleons.

Part 2. `e₁`, `e₂` are the bonds of three neighbouring strands: `eᵢ² = d eᵢ`, `e₁ e₂ e₁ = e₁`, `e₂ e₁ e₂ = e₂`.

* `two_full_bonds`: a vector on which both bonds are full satisfies `d (d² - 1) v = 0`.
* `bond_sum_cubic`: `S = e₁ + e₂` satisfies `((S - d)² - 1) S = 0`, so its values are `0`, `d - 1` and `d + 1`, not `2 d`.
* `bond_sum_value`: a value of `S` on a vector, over a commutative ring.

An equal but smaller share of each bond is not excluded.
-/

namespace QOU.Nuclear.BondEnergyPerContact

variable {R : Type*} [CommRing R]

/-- Binding of `A` nucleons of total isospin `n / 2` on branch `b`. -/
def binding {B : Type*} (E : ℕ → B → R) (b : B) (A n : ℕ) : R := A * E 1 b - E n b

theorem binding_zero {B : Type*} (E : ℕ → B → R) (b : B) (h0 : E 0 b = 0) (A : ℕ) :
    binding E b A 0 = A * E 1 b := by
  simp [binding, h0]

/-- Contact counting contradicts an energy of the total isospin, with both nuclei on the same branch. -/
theorem per_contact_impossible {B : Type*} (E : ℕ → B → R) (b : B) (h0 : E 0 b = 0) {ε : R}
    (h2 : binding E b 2 0 = 1 * ε) (h4 : binding E b 4 0 = 6 * ε) : 4 * ε = 0 := by
  rw [binding_zero E b h0] at h2 h4
  push_cast at h2 h4
  linear_combination 2 * h2 - h4

/-- Any other rule: if four nucleons at isospin zero bind `r` times as much as two, then `(r - 2) * ε = 0`. -/
theorem ratio_forced {B : Type*} (E : ℕ → B → R) (b : B) (h0 : E 0 b = 0) {ε r : R}
    (h2 : binding E b 2 0 = ε) (h4 : binding E b 4 0 = r * ε) : (r - 2) * ε = 0 := by
  rw [binding_zero E b h0] at h2 h4
  push_cast at h2 h4
  linear_combination 2 * h2 - h4

/-- The whole-module form: `u` is the energy of one nucleon, `w` that of the nucleus, each a value at some level and branch. If
the nucleus of two and that of four sit at the same level and branch, then contact counting forces `2 u = 5 ε` and `w = 4 ε`. So a
contact energy can come only from a choice of levels made for that purpose. -/
theorem per_contact_impossible_levels {u w ε : R} (h2 : 2 * u - w = 1 * ε) (h4 : 4 * u - w = 6 * ε) :
    2 * u = 5 * ε ∧ w = 4 * ε :=
  ⟨by linear_combination h4 - h2, by linear_combination h4 - 2 * h2⟩

/-- Leading order at `q = 1`, one strand per nucleon. The main term of the action on `A` strands is `3 A + ∑ (2 - 4 eᵢⱼ)` over
all pairs, and it vanishes at isospin zero; both are hypotheses here. Up to four nucleons every pair touches, so a sum over
touching pairs is the same sum. The total bond is then three times larger for four nucleons than for two, not six times. -/
theorem all_pairs_touch {σ₂ σ₄ : R} (h2 : 3 * 2 + (2 * 1 - 4 * σ₂) = 0) (h4 : 3 * 4 + (2 * 6 - 4 * σ₄) = 0) :
    4 * σ₄ = 3 * (4 * σ₂) := by
  linear_combination 3 * h2 - h4

section Bonds

variable {M : Type*} [AddCommGroup M] [Module R M]

theorem two_full_bonds {d : R} {e₁ e₂ : Module.End R M} (h : e₁ * e₂ * e₁ = e₁) {v : M}
    (h₁ : e₁ v = d • v) (h₂ : e₂ v = d • v) : (d * (d ^ 2 - 1)) • v = 0 := by
  have key : e₁ (e₂ (e₁ v)) = e₁ v := by
    simpa [Module.End.mul_apply] using LinearMap.congr_fun h v
  simp only [h₁, h₂, map_smul, smul_smul] at key
  have : (d * (d ^ 2 - 1)) • v = (d * (d * d)) • v - d • v := by
    rw [← sub_smul]; congr 1; ring
  rw [this, ← mul_assoc, sub_eq_zero.mpr key]

variable {A : Type*} [Ring A] [Algebra R A]

theorem bond_sum_cubic {d : R} {e₁ e₂ : A} (h11 : e₁ * e₁ = d • e₁) (h22 : e₂ * e₂ = d • e₂)
    (h121 : e₁ * e₂ * e₁ = e₁) (h212 : e₂ * e₁ * e₂ = e₂) :
    (e₁ + e₂) * (e₁ + e₂) * (e₁ + e₂) - (2 * d) • ((e₁ + e₂) * (e₁ + e₂)) + (d ^ 2 - 1) • (e₁ + e₂) = 0 := by
  have sq : (e₁ + e₂) * (e₁ + e₂) = d • (e₁ + e₂) + (e₁ * e₂ + e₂ * e₁) := by
    rw [add_mul, mul_add, mul_add, h11, h22, smul_add]; abel
  have a1 : e₁ * e₂ * e₂ = d • (e₁ * e₂) := by rw [mul_assoc, h22, mul_smul_comm]
  have a2 : e₂ * e₁ * e₁ = d • (e₂ * e₁) := by rw [mul_assoc, h11, mul_smul_comm]
  have cu : (e₁ * e₂ + e₂ * e₁) * (e₁ + e₂) = (e₁ + e₂) + d • (e₁ * e₂ + e₂ * e₁) := by
    rw [add_mul, mul_add, mul_add, h121, h212, a1, a2, smul_add]; abel
  rw [sq, add_mul, smul_mul_assoc, sq, cu]
  module

theorem bond_sum_value {d s : R} {e₁ e₂ : Module.End R M} (h11 : e₁ * e₁ = d • e₁) (h22 : e₂ * e₂ = d • e₂)
    (h121 : e₁ * e₂ * e₁ = e₁) (h212 : e₂ * e₁ * e₂ = e₂) {v : M} (hv : (e₁ + e₂) v = s • v) :
    (s * ((s - d) ^ 2 - 1)) • v = 0 := by
  have h := bond_sum_cubic h11 h22 h121 h212
  generalize e₁ + e₂ = S at h hv
  have h' := LinearMap.congr_fun h v
  simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply, hv, map_smul,
    LinearMap.zero_apply] at h'
  rw [← h']
  module

end Bonds

end QOU.Nuclear.BondEnergyPerContact
