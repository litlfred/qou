/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The unit of the contact form and the unit of mass are independent

`prop:gravitational-coupling-scale` shows that a constant rescaling `θ ↦ μ θ` moves the gravitational coupling. The mass side has
its own scale: an additive mass with the pole relation `h² · dressed = bare` stays one after multiplication by any constant.
This file asks whether the relations of the two sides together tie the two units.

* `Relations`: the relations that are used, the trace equation `R = κ F³` on the contact side and the pole relation on the mass side.
* `relations_rescale`: they survive rescaling the contact form by `μ` and the masses by `ν`, for all invertible `μ` and `ν`.
* `ratio_moves`: so they do not determine `m² ℓ`, with `m` a mass and `ℓ` the unit of the contact form, a length squared.
* `contact_unit_free_of_mass_unit`: fixing the mass unit does not help, the contact unit still moves.
* `no_common_scale`: if the ratio of two mass readings is not the same for two states, no rescaling makes the readings agree.
* `clock_and_metric`: a contact form that is both a time and a metric (a length squared) has no unit left to choose.
* `one_unit_excludes_volume_law`: reading every mass as its ring value times one common unit contradicts the muon law `m_μ = m_e V / ħ²`.

The scaling weights of the Webster curvature and of the curvature coefficient are the geometric input. No measured value enters.
-/

namespace QOU.Gravity.ContactUnitAndMassUnit

variable {K : Type*} [CommRing K]

/-- The relations of the two sides: the trace equation for `(R, F, κ)` and the pole relation for `(bare, dressed)`. -/
structure Relations {M S : Type*} (h : K) (R F : M → K) (κ : K) (bare dressed : S → K) : Prop where
  trace : ∀ p, R p = κ * F p ^ 3
  pole : ∀ x, h ^ 2 * dressed x = bare x

/-- Rescale the contact form by the unit `μ` and the masses by `ν`: the relations are kept, with coupling `μ² κ`. -/
theorem relations_rescale {M S : Type*} {h : K} {R F : M → K} {κ : K} {bare dressed : S → K}
    (H : Relations h R F κ bare dressed) (μ : Kˣ) (ν : K) :
    Relations h (fun p => (↑μ⁻¹ : K) * R p) (fun p => (↑μ⁻¹ : K) * F p) ((μ : K) ^ 2 * κ)
      (fun x => ν * bare x) (fun x => ν * dressed x) where
  trace p := by
    have hμ : (μ : K) * (↑μ⁻¹ : K) = 1 := μ.mul_inv
    rw [H.trace p]
    linear_combination -((↑μ⁻¹ : K) * κ * F p ^ 3 * ((μ : K) * (↑μ⁻¹ : K) + 1)) * hμ
  pole x := by
    linear_combination ν * H.pole x

/-- **The ratio moves.** With the masses untouched, rescaling the contact form by a unit `μ ≠ 1` gives data that satisfy the same
relations and have a different `m² ℓ`, where `m = dressed x` is a mass and `ℓ` the unit of the contact form. -/
theorem ratio_moves {M S : Type*} {h : K} {R F : M → K} {κ : K} {bare dressed : S → K}
    (H : Relations h R F κ bare dressed) (x : S) (ℓ : K) (hreg : ∀ a : K, a * (dressed x ^ 2 * ℓ) = 0 → a = 0)
    (μ : Kˣ) (hμ : (μ : K) ≠ 1) :
    Relations h (fun p => (↑μ⁻¹ : K) * R p) (fun p => (↑μ⁻¹ : K) * F p) ((μ : K) ^ 2 * κ) bare dressed ∧
      dressed x ^ 2 * (μ * ℓ) ≠ dressed x ^ 2 * ℓ := by
  refine ⟨by simpa using relations_rescale H μ 1, fun he => ?_⟩
  exact hμ (sub_eq_zero.mp (hreg _ (by linear_combination he)))

/-- Fixing the mass unit (`ν = 1`) leaves the contact unit free, and fixing the contact unit (`μ = 1`) leaves the mass unit free. -/
theorem contact_unit_free_of_mass_unit {M S : Type*} {h : K} {R F : M → K} {κ : K} {bare dressed : S → K}
    (H : Relations h R F κ bare dressed) :
    (∀ μ : Kˣ, Relations h (fun p => (↑μ⁻¹ : K) * R p) (fun p => (↑μ⁻¹ : K) * F p) ((μ : K) ^ 2 * κ) bare dressed) ∧
      ∀ ν : K, Relations h R F κ (fun x => ν * bare x) (fun x => ν * dressed x) := by
  refine ⟨fun μ => ?_, fun ν => ?_⟩
  · simpa using relations_rescale H μ 1
  · simpa using relations_rescale H 1 ν

/-- A second mass reading `k`, such as a kinetic coefficient of the Reeb clock, becomes `a · k` when the contact form is rescaled. If the
two readings are not proportional on two states, no `a` makes them agree on both. -/
theorem no_common_scale {S : Type*} (m k : S → K) (x y : S) (hxy : m x * k y ≠ m y * k x) :
    ¬ ∃ a : K, ∀ z, m z = a * k z := by
  rintro ⟨a, ha⟩
  apply hxy
  rw [ha x, ha y]
  ring

/-- With `ħ` and `c` fixed a time has weight `l` and a length squared has weight `2 l`. A contact form of weight `w` that is both, with no
further constant, has `w = l = 0`: no change of unit is left. -/
theorem clock_and_metric (w l : ℤ) : (w = l ∧ w = 2 * l) ↔ (w = 0 ∧ l = 0) := by
  omega

/-- **One unit for all ring masses excludes the muon law.** Let `p = q⁻¹` with `0 < p ≤ 1`. The mass identity gives the electron word
`T(2,2)` and the muon word `T(2,4)` the values `1 + p² + p⁴ + p⁶` and `p² + p⁴ + p⁶ + p¹²`, up to a common factor. If both masses are these
values times one unit `u > 0`, the relation `(1 - p)² m_μ = V m_e` fails for every `V > 1`. -/
theorem one_unit_excludes_volume_law {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A] {p u V : A}
    (hp : 0 < p) (hp1 : p ≤ 1) (hu : 0 < u) (hV : 1 < V) :
    (1 - p) ^ 2 * (u * (p ^ 2 + p ^ 4 + p ^ 6 + p ^ 12)) ≠ V * (u * (1 + p ^ 2 + p ^ 4 + p ^ 6)) := by
  have h12 : p ^ 12 ≤ 1 := pow_le_one₀ hp.le hp1
  have hsq : (1 - p) ^ 2 ≤ 1 := pow_le_one₀ (sub_nonneg.mpr hp1) (by linarith)
  have hmu : 0 < u * (p ^ 2 + p ^ 4 + p ^ 6 + p ^ 12) := by positivity
  have he : 0 < u * (1 + p ^ 2 + p ^ 4 + p ^ 6) := by positivity
  have h1 : (1 - p) ^ 2 * (u * (p ^ 2 + p ^ 4 + p ^ 6 + p ^ 12)) ≤ u * (p ^ 2 + p ^ 4 + p ^ 6 + p ^ 12) :=
    mul_le_of_le_one_left hmu.le hsq
  have h2 : u * (p ^ 2 + p ^ 4 + p ^ 6 + p ^ 12) ≤ u * (1 + p ^ 2 + p ^ 4 + p ^ 6) :=
    mul_le_mul_of_nonneg_left (by linarith) hu.le
  have h3 : u * (1 + p ^ 2 + p ^ 4 + p ^ 6) < V * (u * (1 + p ^ 2 + p ^ 4 + p ^ 6)) := lt_mul_of_one_lt_left he hV
  exact ((h1.trans h2).trans_lt h3).ne

end QOU.Gravity.ContactUnitAndMassUnit
