import Mathlib.Tactic

/-!
# Trichotomy of an exponent in `[0, 1]`

Moved out of `QOU.Transcendental.FluidDynamics.levi_growth_trichotomy` by the per-theorem
strangler (names and namespace unchanged): ordered-field trichotomy on a bare real.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics

/-- **The trichotomy is exhaustive on `[0, 1]`.** Every exponent in `[0, 1]`
    is `0`, in `(0, 1)`, or `1`. -/
theorem beta_trichotomy {β : ℝ} (h0 : 0 ≤ β) (h1 : β ≤ 1) :
    β = 0 ∨ (0 < β ∧ β < 1) ∨ β = 1 := by
  rcases eq_or_lt_of_le h0 with h | h
  · exact Or.inl h.symm
  · rcases eq_or_lt_of_le h1 with h' | h'
    · exact Or.inr (Or.inr h')
    · exact Or.inr (Or.inl ⟨h, h'⟩)

/-- **The open window is a genuine third case.** When `0 < β < 1`, neither
    `β = 0` nor `β = 1` holds. -/
theorem beta_marginal_undetermined {β : ℝ} (h : 0 < β ∧ β < 1) :
    β ≠ 0 ∧ β ≠ 1 :=
  ⟨ne_of_gt h.1, ne_of_lt h.2⟩

end QOU.FluidDynamics
