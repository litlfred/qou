import QOU.Core.QuaternionPoincareExtension

/-!
# Entries of elements of `SL(2, ℂ)`

The entries of a product and of an inverse, and extensionality.
-/

set_option autoImplicit false

namespace QOU.Core.SlTwoEntries

open QOU.Core.MobiusDivisionRing QOU.Core.QuaternionPoincare

theorem sl_ext {g h : SL2C} (e : ∀ i j, g i j = h i j) : g = h := Subtype.ext (funext fun i => funext fun j => e i j)

theorem mul_entry (g h : SL2C) (i j : Fin 2) : (g * h) i j = g i 0 * h 0 j + g i 1 * h 1 j := by
  obtain ⟨h1, h2, h3, h4⟩ := sl_mul_entries g h
  fin_cases i <;> fin_cases j
  exacts [h1, h2, h3, h4]

theorem inv_entries (g : SL2C) : g⁻¹ 0 0 = g 1 1 ∧ g⁻¹ 0 1 = -g 0 1 ∧ g⁻¹ 1 0 = -g 1 0 ∧ g⁻¹ 1 1 = g 0 0 := by
  have h : g⁻¹ = slMk (g 1 1) (-g 0 1) (-g 1 0) (g 0 0) (by linear_combination sl_det g) := by
    refine inv_eq_of_mul_eq_one_right (sl_ext fun i j => ?_)
    obtain ⟨a, b, c, d⟩ := slMk_entries (g 1 1) (-g 0 1) (-g 1 0) (g 0 0) (by linear_combination sl_det g)
    rw [mul_entry]
    have h00 : (1 : SL2C) 0 0 = 1 := rfl
    have h01 : (1 : SL2C) 0 1 = 0 := rfl
    have h10 : (1 : SL2C) 1 0 = 0 := rfl
    have h11 : (1 : SL2C) 1 1 = 1 := rfl
    fin_cases i <;> fin_cases j <;> simp only [Fin.zero_eta, Fin.mk_one, a, b, c, d, h00, h01, h10, h11]
    · linear_combination sl_det g
    · ring
    · ring
    · linear_combination sl_det g
  rw [h]
  exact slMk_entries _ _ _ _ _

end QOU.Core.SlTwoEntries
