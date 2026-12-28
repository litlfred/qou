import QOU.Core.GluingEdgePotential

/-!
# The steps between the flags of a gluing, vertex by vertex
-/

set_option autoImplicit false

namespace QOU.Core.GluingFlags

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Equiv

variable {n : ℕ} {G : Gluing n}

theorem step_zero_apply (h : G.WellFormed) (x : TetFlag n) : (step h 0 x).1 = x.1 ∧ (step h 0 x).2 0 = x.2 1 ∧ (step h 0 x).2 1 = x.2 0 ∧
    (step h 0 x).2 2 = x.2 2 ∧ (step h 0 x).2 3 = x.2 3 := by
  refine ⟨rfl, ?_⟩
  show (x.2 * swap 0 1 : Perm (Fin 4)) 0 = _ ∧ (x.2 * swap 0 1 : Perm (Fin 4)) 1 = _ ∧ (x.2 * swap 0 1 : Perm (Fin 4)) 2 = _ ∧
    (x.2 * swap 0 1 : Perm (Fin 4)) 3 = _
  simp only [Perm.mul_apply, swap_apply_left, swap_apply_right, swap_apply_of_ne_of_ne (show (2 : Fin 4) ≠ 0 by decide) (show (2 : Fin 4) ≠ 1 by decide),
    swap_apply_of_ne_of_ne (show (3 : Fin 4) ≠ 0 by decide) (show (3 : Fin 4) ≠ 1 by decide), and_self]

theorem step_one_apply (h : G.WellFormed) (x : TetFlag n) : (step h 1 x).1 = x.1 ∧ (step h 1 x).2 0 = x.2 0 ∧ (step h 1 x).2 1 = x.2 2 ∧
    (step h 1 x).2 2 = x.2 1 ∧ (step h 1 x).2 3 = x.2 3 := by
  refine ⟨rfl, ?_⟩
  show (x.2 * swap 1 2 : Perm (Fin 4)) 0 = _ ∧ (x.2 * swap 1 2 : Perm (Fin 4)) 1 = _ ∧ (x.2 * swap 1 2 : Perm (Fin 4)) 2 = _ ∧
    (x.2 * swap 1 2 : Perm (Fin 4)) 3 = _
  simp only [Perm.mul_apply, swap_apply_left, swap_apply_right, swap_apply_of_ne_of_ne (show (0 : Fin 4) ≠ 1 by decide) (show (0 : Fin 4) ≠ 2 by decide),
    swap_apply_of_ne_of_ne (show (3 : Fin 4) ≠ 1 by decide) (show (3 : Fin 4) ≠ 2 by decide), and_self]

theorem step_two_apply (h : G.WellFormed) (x : TetFlag n) : (step h 2 x).1 = x.1 ∧ (step h 2 x).2 0 = x.2 0 ∧ (step h 2 x).2 1 = x.2 1 ∧
    (step h 2 x).2 2 = x.2 3 ∧ (step h 2 x).2 3 = x.2 2 := by
  refine ⟨rfl, ?_⟩
  show (x.2 * swap 2 3 : Perm (Fin 4)) 0 = _ ∧ (x.2 * swap 2 3 : Perm (Fin 4)) 1 = _ ∧ (x.2 * swap 2 3 : Perm (Fin 4)) 2 = _ ∧
    (x.2 * swap 2 3 : Perm (Fin 4)) 3 = _
  simp only [Perm.mul_apply, swap_apply_left, swap_apply_right, swap_apply_of_ne_of_ne (show (0 : Fin 4) ≠ 2 by decide) (show (0 : Fin 4) ≠ 3 by decide),
    swap_apply_of_ne_of_ne (show (1 : Fin 4) ≠ 2 by decide) (show (1 : Fin 4) ≠ 3 by decide), and_self]

theorem step_three_apply (h : G.WellFormed) (x : TetFlag n) : (step h 3 x).1 = (G.partner x.1 (x.2 3)).1 ∧ ∀ j, (step h 3 x).2 j = G.perm x.1 (x.2 3) (x.2 j) :=
  ⟨rfl, fun _ => rfl⟩

end QOU.Core.GluingFlags
