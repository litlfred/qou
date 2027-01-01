/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.MassTheory.PhotonIRZeroMode

/-!
# One rule for the surface constants of the electromagnetic and electroweak relations

The relation for `1/α` carries the constant `2/(3π)` and the electroweak relation carries `1/π`.
Each tree term is built from torus knots or links, its *carriers*: `T(2,9), T(3,5)` for the first
and `T(2,4), T(2,6), T(2,8)` for the second. Close the boundary circles of each carrier's fibre
surface, and let `z` be the total first Betti number of these closed surfaces divided by their
total Gauss–Bonnet area. This file proves that `z = 2/(3π)` for the first list and `z = 1/π` for
the second.

`π` is a symbol `p` in a commutative ring, and `z` is described by the equation
`z * area = (total Betti number)`, so nothing is divided. The area of a closed surface of genus `g`
is `areaP p g = 4 p (g - 1)`, as in `QOU.MassTheory.PhotonIRZeroMode`. It is `0` for the torus,
which is the closed surface of `T(2,4)`.

**What is not proved.** That such a number adds to an inverse coupling is an assumption of both
relations, and so is closing the boundary circles of the electroweak links. The rule was found with
both constants known. See `docs/audits/2026-12-29-surface-constant-carrier-surfaces.md`.
-/

namespace QOU.StandardModel.CarrierSurfaceZeroMode

open QOU.Archimedean.PhotonIRZeroMode

/-! ## The carriers and their surfaces -/

/-- Minus the Euler number of the fibre surface of the torus link `T(a, b)`: `ab - a - b`. -/
def negEulerOpen (c : ℕ × ℕ) : ℤ := (c.1 : ℤ) * c.2 - c.1 - c.2

/-- The number of boundary circles, which is the number of components of `T(a, b)`. -/
def holes (c : ℕ × ℕ) : ℕ := Nat.gcd c.1 c.2

/-- `g` is the genus of the fibre surface of `T(a, b)`: `-χ = 2g - 2 + (number of holes)`. -/
def IsGenus (c : ℕ × ℕ) (g : ℕ) : Prop := negEulerOpen c = 2 * g - 2 + holes c

/-- Carriers of the tree term of `1/α`. -/
def emCarriers : List (ℕ × ℕ) := [(2, 9), (3, 5)]

/-- Carriers of the electroweak tree term. -/
def ewCarriers : List (ℕ × ℕ) := [(2, 4), (2, 6), (2, 8)]

/-- The genus of a fibre surface is determined by the link. -/
theorem isGenus_unique {c : ℕ × ℕ} {g g' : ℕ} (h : IsGenus c g) (h' : IsGenus c g') : g = g' := by
  unfold IsGenus at h h'
  omega

/-- Both carriers of `1/α` have genus `4`, the genus of Bring's surface. -/
theorem em_genera : List.Forall₂ IsGenus emCarriers [4, 4] := by
  simp [emCarriers, IsGenus, negEulerOpen, holes]

/-- The electroweak carriers have genera `1, 2, 3`. -/
theorem ew_genera : List.Forall₂ IsGenus ewCarriers [1, 2, 3] := by
  simp [ewCarriers, IsGenus, negEulerOpen, holes]

/-! ## The rule -/

/-- Total first Betti number of closed surfaces with the given genera. -/
def totalBetti (gs : List ℕ) : ℕ := (gs.map betti1).sum

section Rule

variable {K : Type*} [CommRing K]

/-- Total Gauss–Bonnet area, with `p` standing for `π`. -/
def totalArea (p : K) (gs : List ℕ) : K := (gs.map (areaP p)).sum

/-- `z` is the number of harmonic modes per unit area on the closed surfaces with genera `gs`. -/
def IsModeDensity (p : K) (gs : List ℕ) (z : K) : Prop := z * totalArea p gs = totalBetti gs

/-- For one surface this is the relation `z · Area = b₁` used for Bring's surface. -/
theorem isModeDensity_singleton (p : K) (g : ℕ) (z : K) :
    IsModeDensity p [g] z ↔ z * areaP p g = betti1 g := by
  simp [IsModeDensity, totalArea, totalBetti]

variable [IsDomain K] [CharZero K]

/-- Several copies of one surface have the same mode density as a single copy. -/
theorem isModeDensity_replicate (p : K) (g : ℕ) (z : K) {n : ℕ} (hn : n ≠ 0) :
    IsModeDensity p (List.replicate n g) z ↔ IsModeDensity p [g] z := by
  have hn' : (n : K) ≠ 0 := Nat.cast_ne_zero.mpr hn
  rw [isModeDensity_singleton]
  simp only [IsModeDensity, totalArea, totalBetti, List.map_replicate, List.sum_replicate,
    nsmul_eq_mul, smul_eq_mul, Nat.cast_mul]
  constructor
  · intro h
    exact mul_left_cancel₀ hn' (by linear_combination h)
  · intro h
    linear_combination (n : K) * h

/-- **The constant of `1/α`.** The rule gives `3 π z = 2`, that is `z = 2/(3π)`. -/
theorem em_modeDensity_iff (p z : K) : IsModeDensity p [4, 4] z ↔ 3 * p * z = 2 := by
  have h8 : (8 : K) ≠ 0 := by norm_num
  simp only [IsModeDensity, totalArea, totalBetti, areaP, betti1, List.map_cons, List.map_nil,
    List.sum_cons, List.sum_nil]
  push_cast
  constructor
  · intro h
    exact mul_left_cancel₀ h8 (by linear_combination h)
  · intro h
    linear_combination 8 * h

/-- **The electroweak constant.** The same rule gives `π z = 1`, that is `z = 1/π`. -/
theorem ew_modeDensity_iff (p z : K) : IsModeDensity p [1, 2, 3] z ↔ p * z = 1 := by
  have h12 : (12 : K) ≠ 0 := by norm_num
  simp only [IsModeDensity, totalArea, totalBetti, areaP, betti1, List.map_cons, List.map_nil,
    List.sum_cons, List.sum_nil]
  push_cast
  constructor
  · intro h
    exact mul_left_cancel₀ h12 (by linear_combination h)
  · intro h
    linear_combination 12 * h

/-- **Both constants from the carriers.** Whatever genera the fibre surfaces of the carriers have,
the mode density of their closed surfaces is `2/(3π)` for `1/α` and `1/π` for the electroweak
relation. -/
theorem surface_constants_from_carriers {gsEM gsEW : List ℕ}
    (hEM : List.Forall₂ IsGenus emCarriers gsEM) (hEW : List.Forall₂ IsGenus ewCarriers gsEW)
    (p z w : K) :
    (IsModeDensity p gsEM z ↔ 3 * p * z = 2) ∧ (IsModeDensity p gsEW w ↔ p * w = 1) := by
  have huniq : ∀ {cs : List (ℕ × ℕ)} {gs gs' : List ℕ},
      List.Forall₂ IsGenus cs gs → List.Forall₂ IsGenus cs gs' → gs = gs' := by
    intro cs gs gs' h
    induction h generalizing gs' with
    | nil => intro h'; cases h'; rfl
    | cons hd _ ih =>
      intro h'
      cases h' with
      | cons hd' tl' => rw [isGenus_unique hd hd', ih tl']
  rw [huniq hEM em_genera, huniq hEW ew_genera]
  exact ⟨em_modeDensity_iff p z, ew_modeDensity_iff p w⟩

end Rule

/-- The closed surfaces of the electroweak carriers have the area of Bring's surface, `12π`. -/
theorem ew_totalArea_eq_bring {K : Type*} [CommRing K] (p : K) :
    totalArea p [1, 2, 3] = areaP p 4 := by
  simp only [totalArea, areaP, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  push_cast
  ring

/-! ## Two limits of the rule -/

/-- Closing the holes matters. With them left open the first Betti number is `1 - χ`, and the
totals are `16` against `14` for `1/α` and `15` against `12` for the electroweak relation, in place
of the closed `16 : 12` and `12 : 6`. -/
theorem open_surface_totals :
    (emCarriers.map fun c => 1 + negEulerOpen c).sum = 16 ∧
      (emCarriers.map negEulerOpen).sum = 14 ∧
      (ewCarriers.map fun c => 1 + negEulerOpen c).sum = 15 ∧
      (ewCarriers.map negEulerOpen).sum = 12 := by
  decide

/-- Counting carriers as holes in one surface does not work. A surface of genus `h` with `n ≥ 1`
holes has first Betti number `2h + n - 1` and `-χ = 2h - 2 + n`. No genus `h` gives the ratio `4/3`
needed for `1/α` with two holes. -/
theorem no_genus_with_two_holes (h : ℕ) : 3 * (2 * (h : ℤ) + 2 - 1) ≠ 4 * (2 * h - 2 + 2) := by
  omega

end QOU.StandardModel.CarrierSurfaceZeroMode
