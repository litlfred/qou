import QOU.Core.SlTwoEntries

/-!
# Powers of diagonal matrices, and rows moved by triangular matrices

Archimedean step: T1 diag_zpow_and_row
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries QOU.Core.MobiusDivisionRing QOU.Core.QuaternionPoincare

/-- **The powers of a diagonal matrix are diagonal**, and a row that kills the vector `h⁻¹ e₀` is multiplied by a number by every matrix `δ` for which
`h δ h⁻¹` is upper triangular. -/
theorem diag_zpow_and_row : (∀ {g : SL2C}, g 1 0 = 0 → g 0 1 = 0 → ∀ n : ℤ, (g ^ n) 1 0 = 0 ∧ (g ^ n) 0 1 = 0) ∧
    ∀ {h δ : SL2C} {x : Fin 2 → ℂ}, x 0 * h⁻¹ 0 0 + x 1 * h⁻¹ 1 0 = 0 → (h * δ * h⁻¹) 1 0 = 0 → ∃ e : ℂ, ∀ j, x 0 * δ 0 j + x 1 * δ 1 j = e * x j := by
  refine ⟨fun {g} h1 h2 n => ?_, fun {h δ x} hx hδ => ⟨(h * δ * h⁻¹) 1 1, fun j => ?_⟩⟩
  · obtain ⟨-, i1, i2, -⟩ := inv_entries g
    have one : (1 : SL2C) 1 0 = 0 ∧ (1 : SL2C) 0 1 = 0 := ⟨rfl, rfl⟩
    induction n using Int.induction_on with
    | zero => rw [zpow_zero]; exact one
    | succ n ih => rw [zpow_add_one, mul_entry, mul_entry, ih.1, ih.2, h1, h2]; simp
    | pred n ih => rw [zpow_sub_one, mul_entry, mul_entry, ih.1, ih.2, i1, i2, h1, h2]; simp
  · obtain ⟨i0, i1, i2, i3⟩ := inv_entries h
    have hd := sl_det h
    have hx' : ∀ j, x j = (x 0 * h⁻¹ 0 1 + x 1 * h⁻¹ 1 1) * h 1 j := fun j => by
      rw [i0, i2] at hx
      rw [i1, i3]
      fin_cases j
      · show x 0 = _ * h 1 0
        linear_combination (-(x 0)) * hd + h 0 0 * hx
      · show x 1 = _ * h 1 1
        linear_combination (-(x 1)) * hd + h 0 1 * hx
    have h3 : ∀ j, h 1 0 * δ 0 j + h 1 1 * δ 1 j = (h * δ * h⁻¹) 1 1 * h 1 j := fun j => by
      have e : h * δ = (h * δ * h⁻¹) * h := by group
      rw [← mul_entry, e, mul_entry, hδ, zero_mul, zero_add, ← e]
    linear_combination δ 0 j * hx' 0 + δ 1 j * hx' 1 - (h * δ * h⁻¹) 1 1 * hx' j + (x 0 * h⁻¹ 0 1 + x 1 * h⁻¹ 1 1) * h3 j

end QOU.HyperbolicVolume.Neumann
