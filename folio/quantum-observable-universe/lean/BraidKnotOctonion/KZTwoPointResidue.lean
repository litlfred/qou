import MathlibExt.KZHolonomy.EquivariantResidues
import MathlibExt.KZHolonomy.FlatnessGeneral
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fintype.Perm

/-!
# The residue family of two points

On two points the KZ data is one element `X`: the residues are `Ω₀₁ = Ω₁₀ = X`, `Ω_aa = 0`.
They satisfy the 4T relations with nothing to check, and are equivariant for a representation
`P` of `S₂` exactly when `X` commutes with `P(s)`. No analysis.
-/

set_option autoImplicit false

namespace KZHolonomy.General

variable {R : Type*} [Ring R]

/-- The residues of two points: `X` off the diagonal, `0` on it. -/
def twoPt (X : R) : Fin 2 → Fin 2 → R := fun a b => if a = b then 0 else X

@[simp] theorem twoPt_01 (X : R) : twoPt X 0 1 = X := rfl
@[simp] theorem twoPt_10 (X : R) : twoPt X 1 0 = X := rfl

theorem twoPt_fourT (X : R) : FourT (twoPt X) where
  symm a b := by fin_cases a <;> fin_cases b <;> rfl
  disj a b c d hac had hbc hbd := by
    fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;> simp_all [twoPt]
  tri a b d hab hbd had := by
    fin_cases a <;> fin_cases b <;> fin_cases d <;> simp_all

theorem twoPt_equivariant {P : Equiv.Perm (Fin 2) →* R} {X : R}
    (hX : P (Equiv.swap 0 1) * X = X * P (Equiv.swap 0 1)) : Equivariant P (twoPt X) where
  comm π a b := by
    have hπ : π = 1 ∨ π = Equiv.swap 0 1 := by revert π; decide
    have hab : π a = π b ↔ a = b := π.injective.eq_iff
    simp only [twoPt, hab]
    split_ifs
    · simp
    · rcases hπ with rfl | rfl
      · simp
      · exact hX

end KZHolonomy.General
