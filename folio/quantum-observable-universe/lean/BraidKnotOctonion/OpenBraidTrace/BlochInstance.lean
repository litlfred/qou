import BraidKnotOctonion.OpenBraidTrace.FiveTermCore
import QOU.MassTheory.PreBlochSymmetry

/-!
# Six times the pre-Bloch symbol is a dilogarithm function

Over an infinite field, `z ↦ 6[z]` satisfies `IsDilog`.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.PreBlochSymmetry QOU.Archimedean.SubstantiveFillers
  QOU.Archimedean.TriangulationBlochClass

variable {F : Type*} [Field F] [DecidableEq F] [Infinite F]

omit [Field F] [DecidableEq F] in
/-- An infinite field has a number outside every finite set. -/
theorem exists_avoid (s : Finset F) : ∃ a, a ∉ s := Infinite.exists_notMem_finset s

/-- **Six times the symbol `[z]` in the pre-Bloch group is a dilogarithm function**, over every infinite field. -/
theorem isDilog_six_cls : IsDilog (fun z : F => (6 : ℕ) • cls z) where
  five x y hx hx1 hy hy1 hxy := by
    have h1 : (1 : F) - x ≠ 0 := sub_ne_zero.2 hx1.symm
    have h2 : (1 : F) - y ≠ 0 := sub_ne_zero.2 hy1.symm
    have h := five_term (x := x) (y := y) (t := y / x) (s := (1 - x) / (1 - y))
      ⟨hx.isUnit, h1.isUnit, hy.isUnit, h2.isUnit, (sub_ne_zero.2 hxy).isUnit⟩
      (div_mul_cancel₀ _ hx) (div_mul_cancel₀ _ h2)
    have h3 : (1 : F) - y⁻¹ ≠ 0 := by
      rw [show (1 : F) - y⁻¹ = -(1 - y) / y by field_simp; ring]; exact div_ne_zero (neg_ne_zero.2 h2) hy
    have e : (1 - x⁻¹) / (1 - y⁻¹) = y / x * ((1 - x) / (1 - y)) := by
      rw [show (1 : F) - y⁻¹ = -(1 - y) / y by field_simp; ring, show (1 : F) - x⁻¹ = -(1 - x) / x by field_simp; ring]
      field_simp
    rw [e]
    linear_combination (norm := module) (6 : ℕ) • h
  inv z hz hz1 := by
    obtain ⟨a, ha⟩ := exists_avoid ({0, 1, z⁻¹} : Finset F)
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at ha
    have h3 : (1 : F) - a * z ≠ 0 := fun h => ha.2.2 (eq_inv_of_mul_eq_one_left (by linear_combination -h))
    have h := two_smul_invSum_of_aux (isUnit_iff_ne_zero.2 ha.1) hz.isUnit
      (sub_ne_zero.2 (Ne.symm ha.2.1)).isUnit (sub_ne_zero.2 hz1.symm).isUnit h3.isUnit
    rw [invSum, Ring.inverse_eq_inv'] at h
    linear_combination (norm := module) (3 : ℕ) • h
  co z hz hz1 := by
    obtain ⟨y, hy⟩ := exists_avoid ({0, 1, -1, 2, 2⁻¹, z} : Finset F)
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hy
    obtain ⟨y0, y1, y2, y3, y4, y5⟩ := hy
    have h1 : (1 : F) - y ≠ 0 := sub_ne_zero.2 (Ne.symm y1)
    have h2 : (1 : F) - y ^ 2 ≠ 0 := by
      rw [show 1 - y ^ 2 = (1 - y) * (y - -1) by ring]; exact mul_ne_zero h1 (sub_ne_zero.2 y2)
    have h3 : (1 : F) - (1 - y) ^ 2 ≠ 0 := by
      rw [show 1 - (1 - y) ^ 2 = -(y * (y - 2)) by ring]; exact neg_ne_zero.2 (mul_ne_zero y0 (sub_ne_zero.2 y3))
    have h4 : (1 : F) - (1 - Ring.inverse y) ^ 2 ≠ 0 := by
      rw [Ring.inverse_eq_inv', show 1 - (1 - y⁻¹) ^ 2 = (2 * y - 1) / y ^ 2 by field_simp; ring]
      refine div_ne_zero (fun h => y4 ?_) (pow_ne_zero 2 y0)
      exact eq_inv_of_mul_eq_one_right (by linear_combination h)
    have h := six_smul_reflSum (isUnit_iff_ne_zero.2 y0) h2.isUnit h3.isUnit h4.isUnit
    rw [← reflSum_eq (x := z) ⟨hz.isUnit, (sub_ne_zero.2 hz1.symm).isUnit, isUnit_iff_ne_zero.2 y0, h1.isUnit,
      (sub_ne_zero.2 (Ne.symm y5)).isUnit⟩, reflSum] at h
    linear_combination (norm := module) h

end BraidKnotOctonion.OpenBraidTrace
