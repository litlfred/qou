import QOU.Core.GluingPermSign
import Mathlib.GroupTheory.Perm.Fin

/-!
# The flags of a gluing

A flag of a glued tetrahedron `i` is a permutation `σ` of its vertices: the vertex `σ 0`, the edge `σ 0, σ 1`, the face opposite `σ 3`. The steps
`0, 1, 2` change the vertex, the edge and the face, and the step `3` goes to the tetrahedron on the other side of the face.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, §4.
-/

set_option autoImplicit false

namespace QOU.Core.GluingFlags

open QOU.Core.IdealGluingCombinatorics QOU.Core.GluingPermSign Equiv

variable {n : ℕ} {G : Gluing n}

/-- A flag of a tetrahedron. -/
abbrev TetFlag (n : ℕ) := Fin n × Perm (Fin 4)

/-- The correspondence of the vertices at a face, as a permutation. -/
def permEquiv (h : G.WellFormed) (i : Fin n) (k : Fin 4) : Perm (Fin 4) where
  toFun := G.perm i k
  invFun := G.perm (G.partner i k).1 (G.partner i k).2
  left_inv := h.2.2.2.1 i k
  right_inv m := by
    have := h.2.2.2.1 (G.partner i k).1 (G.partner i k).2 m
    rwa [h.2.1 i k] at this

/-- The sign of a flag. -/
def sgn (x : TetFlag n) : ℤ := (Perm.sign x.2 : ℤ)

/-- The steps. -/
def step (h : G.WellFormed) : Fin 4 → TetFlag n → TetFlag n
  | 0, x => (x.1, x.2 * swap 0 1)
  | 1, x => (x.1, x.2 * swap 1 2)
  | 2, x => (x.1, x.2 * swap 2 3)
  | 3, x => ((G.partner x.1 (x.2 3)).1, permEquiv h x.1 (x.2 3) * x.2)

theorem step_step (h : G.WellFormed) : ∀ j x, step h j (step h j x) = x
  | 0, x => by simp [step, mul_assoc]
  | 1, x => by simp [step, mul_assoc]
  | 2, x => by simp [step, mul_assoc]
  | 3, ⟨i, σ⟩ => by
    have e : permEquiv h i (σ 3) (σ 3) = (G.partner i (σ 3)).2 := h.2.2.1 i (σ 3)
    refine Prod.ext ?_ (Equiv.ext fun m => ?_)
    · show (G.partner (G.partner i (σ 3)).1 (permEquiv h i (σ 3) (σ 3))).1 = i
      rw [e, h.2.1]
    · show G.perm (G.partner i (σ 3)).1 (permEquiv h i (σ 3) (σ 3)) (G.perm i (σ 3) (σ m)) = σ m
      rw [e, h.2.2.2.1]

theorem sgn_step (h : G.WellFormed) : ∀ j x, sgn (step h j x) = -sgn x
  | 0, x => by simp [step, sgn, Perm.sign_mul]
  | 1, x => by simp [step, sgn, Perm.sign_mul]
  | 2, x => by simp [step, sgn, Perm.sign_mul]
  | 3, ⟨i, σ⟩ => by
    have : Perm.sign (permEquiv h i (σ 3)) = -1 := sign_eq_neg_one_of_inversions _ (h.2.2.2.2 i (σ 3))
    simp [step, sgn, Perm.sign_mul, this]

theorem sgn_eq (x : TetFlag n) : sgn x = 1 ∨ sgn x = -1 := by
  rcases Int.units_eq_one_or (Perm.sign x.2) with h | h <;> simp [sgn, h]

theorem step_ne (h : G.WellFormed) (j : Fin 4) (x : TetFlag n) : step h j x ≠ x := fun e => by
  have := sgn_step h j x
  rw [e] at this
  rcases sgn_eq x with h | h <;> omega

end QOU.Core.GluingFlags
