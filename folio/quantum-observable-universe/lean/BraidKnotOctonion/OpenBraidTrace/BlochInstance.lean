import BraidKnotOctonion.OpenBraidTrace.FiveTermCore
import QOU.MassTheory.PreBlochSymmetry
import Mathlib.RingTheory.LocalRing.ResidueField.Basic

/-!
# Six times the pre-Bloch symbol is a dilogarithm function

Over a commutative ring with enough units, `z ↦ 6[z]` satisfies `IsDilog`. `EnoughUnits` says that two generic choices of
a unit exist. It holds for every local ring with infinite residue field, so for every infinite field.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.PreBlochSymmetry QOU.Archimedean.SubstantiveFillers
  QOU.Archimedean.TriangulationBlochClass

/-- Two generic choices of a unit, for each unit `z`. -/
class EnoughUnits (R : Type*) [CommRing R] : Prop where
  one : ∀ z : Rˣ, ∃ a : R, IsUnit a ∧ IsUnit (1 - a) ∧ IsUnit (1 - a * z)
  two : ∀ z : Rˣ, ∃ y : R, IsUnit y ∧ IsUnit (1 - y) ∧ IsUnit (1 + y) ∧ IsUnit (2 - y) ∧ IsUnit (2 * y - 1) ∧ IsUnit ((z : R) - y)

/-- A local ring with infinite residue field has enough units. -/
theorem enoughUnits_of_isLocalRing (R : Type*) [CommRing R] [IsLocalRing R] [Infinite (IsLocalRing.ResidueField R)] :
    EnoughUnits R := by
  have key : ∀ s : Set (IsLocalRing.ResidueField R), s.Finite → ∃ a : R, IsLocalRing.residue R a ∉ s := fun s hs => by
    obtain ⟨b, hb⟩ := hs.exists_notMem
    obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective b
    exact ⟨a, hb⟩
  have un : ∀ x : R, IsLocalRing.residue R x ≠ 0 → IsUnit x := fun x h => by
    by_contra h'; exact h ((IsLocalRing.residue_eq_zero_iff x).2 h')
  constructor
  · intro z
    obtain ⟨a, ha⟩ := key {0, 1, (IsLocalRing.residue R z)⁻¹} (by simp)
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at ha
    refine ⟨a, un _ ha.1, un _ ?_, un _ ?_⟩
    · rw [map_sub, map_one]; exact sub_ne_zero.2 (Ne.symm ha.2.1)
    · rw [map_sub, map_one, map_mul]; exact fun h => ha.2.2 (eq_inv_of_mul_eq_one_left (by linear_combination -h))
  · intro z
    obtain ⟨y, hy⟩ := key {0, 1, -1, 2, 2⁻¹, IsLocalRing.residue R z} (by simp)
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at hy
    obtain ⟨y0, y1, y2, y3, y4, y5⟩ := hy
    refine ⟨y, un _ y0, un _ ?_, un _ ?_, un _ ?_, un _ ?_, un _ ?_⟩
    · rw [map_sub, map_one]; exact sub_ne_zero.2 (Ne.symm y1)
    · rw [map_add, map_one]; exact fun h => y2 (by linear_combination h)
    · rw [map_sub, map_ofNat]; exact sub_ne_zero.2 (Ne.symm y3)
    · rw [map_sub, map_mul, map_ofNat, map_one]; exact fun h => y4 (eq_inv_of_mul_eq_one_right (by linear_combination h))
    · rw [map_sub]; exact sub_ne_zero.2 (Ne.symm y5)

variable {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R] [EnoughUnits R]

/-- **Six times the symbol `[z]` in the pre-Bloch group is a dilogarithm function.** -/
theorem isDilog_six_cls : IsDilog (fun z : Rˣ => (6 : ℕ) • cls (z : R)) where
  five x y x1 y1 m hx hy hm := by
    have h1 : IsUnit (1 - (x : R)) := by rw [hx]; exact x1.isUnit
    have h2 : IsUnit (1 - (y : R)) := by rw [hy]; exact y1.isUnit
    have e : (x : R) - y = x * m := by
      rw [← hm, mul_sub, mul_one, ← Units.val_mul, show x * (y / x) = y by mono]
    have h := five_term (x := (x : R)) (y := y) (t := (y / x : Rˣ)) (s := (x1 / y1 : Rˣ))
      ⟨x.isUnit, h1, y.isUnit, h2, by rw [e]; exact x.isUnit.mul m.isUnit⟩
      (by rw [← Units.val_mul, show y / x * x = y by mono])
      (by rw [hx, hy, ← Units.val_mul, show x1 / y1 * y1 = x1 by mono])
    simp only [Units.val_mul (y / x)]
    linear_combination (norm := module) (6 : ℕ) • h
  inv z w hz := by
    obtain ⟨a, ha, ha1, ha2⟩ := EnoughUnits.one z
    have h := two_smul_invSum_of_aux ha z.isUnit ha1 (by rw [hz]; exact w.isUnit) ha2
    rw [invSum, Ring.inverse_unit] at h
    linear_combination (norm := module) (3 : ℕ) • h
  co z w hz := by
    obtain ⟨y, y0, y1, y2, y3, y4, y5⟩ := EnoughUnits.two z
    have h4 : IsUnit (1 - (1 - Ring.inverse y) ^ 2) := by
      have e := Ring.mul_inverse_cancel y y0
      rw [show 1 - (1 - Ring.inverse y) ^ 2 = (2 * y - 1) * Ring.inverse y ^ 2 by linear_combination -2 * Ring.inverse y * e]
      exact y4.mul (y0.ringInverse.pow 2)
    have h := six_smul_reflSum y0 (by rw [show 1 - y ^ 2 = (1 - y) * (1 + y) by ring]; exact y1.mul y2)
      (by rw [show 1 - (1 - y) ^ 2 = y * (2 - y) by ring]; exact y0.mul y3) h4
    rw [← reflSum_eq (x := (z : R)) ⟨z.isUnit, by rw [hz]; exact w.isUnit, y0, y1, y5⟩, reflSum, hz] at h
    linear_combination (norm := module) h

end BraidKnotOctonion.OpenBraidTrace
