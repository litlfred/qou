/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.ProjectiveZeros.Points
import QOU.BringsSurface.ReyesCaroccaWeierstrass

set_option autoImplicit false

/-!
# The equations of Bring's curve as a family of polynomials
-/

open MvPolynomial

namespace BringSurface

open QOU.BringsSurface.ReyesCaroccaWeierstrass

/-- The three equations of Bring's curve, as a family. -/
noncomputable def bringFamily : Fin 3 → MvPolynomial (Fin 5) ℂ := fun j => ∑ i, X i ^ ((j : ℕ) + 1)

theorem range_bringFamily : Set.range bringFamily = bringEqs := by
  ext p
  simp [bringFamily, bringEqs, Fin.exists_fin_succ, eq_comm]

theorem bringFamily_homogeneous (j : Fin 3) : ∃ d, (bringFamily j).IsHomogeneous d :=
  ⟨(j : ℕ) + 1, IsHomogeneous.sum _ _ _ fun i _ => by simpa using (isHomogeneous_X ℂ i).pow ((j : ℕ) + 1)⟩

theorem isZero_iff {v : Fin 5 → ℂ} : (∀ j, eval v (bringFamily j) = 0) ↔ v 0 + v 1 + v 2 + v 3 + v 4 = 0 ∧
    v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 + v 4 ^ 2 = 0 ∧ v 0 ^ 3 + v 1 ^ 3 + v 2 ^ 3 + v 3 ^ 3 + v 4 ^ 3 = 0 := by
  simp [bringFamily, Fin.forall_fin_succ, Fin.sum_univ_five]

end BringSurface
