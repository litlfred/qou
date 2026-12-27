import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.Abel
import Mathlib.Algebra.BigOperators.Fin

/-!
# Signed sums over the permutations of four letters

A signed sum over the permutations of `Fin 4`, written out in its 24 terms.
-/

set_option autoImplicit false

namespace MathlibExt.PermFourSum

open Equiv Finset

/-- The six terms with the first letter fixed. -/
def six {M : Type*} [AddCommGroup M] (f : Fin 4 → Fin 4 → Fin 4 → M) (b c d : Fin 4) : M :=
  f b c d - f b d c + f c d b - f c b d + f d b c - f d c b

/-- The permutations with their signs. -/
theorem perms : (univ : Finset (Perm (Fin 4))).val.map (fun σ => ((Perm.sign σ : ℤ), σ 0, σ 1, σ 2, σ 3)) =
    ({(1, 0, 1, 2, 3), (-1, 0, 1, 3, 2), (-1, 0, 2, 1, 3), (1, 0, 2, 3, 1), (1, 0, 3, 1, 2), (-1, 0, 3, 2, 1), (-1, 1, 0, 2, 3), (1, 1,
      0, 3, 2), (1, 1, 2, 0, 3), (-1, 1, 2, 3, 0), (-1, 1, 3, 0, 2), (1, 1, 3, 2, 0), (1, 2, 0, 1, 3), (-1, 2, 0, 3, 1), (-1, 2, 1, 0,
      3), (1, 2, 1, 3, 0), (1, 2, 3, 0, 1), (-1, 2, 3, 1, 0), (-1, 3, 0, 1, 2), (1, 3, 0, 2, 1), (1, 3, 1, 0, 2), (-1, 3, 1, 2, 0), (-1,
      3, 2, 0, 1), (1, 3, 2, 1, 0)} : Multiset (ℤ × Fin 4 × Fin 4 × Fin 4 × Fin 4)) := by
  decide

theorem sum_perm_four {M : Type*} [AddCommGroup M] (f : Fin 4 → Fin 4 → Fin 4 → Fin 4 → M) :
    ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • f (σ 0) (σ 1) (σ 2) (σ 3) =
      six (f 0) 1 2 3 - six (f 1) 0 2 3 + six (f 2) 0 1 3 - six (f 3) 0 1 2 := by
  have h := congrArg (fun s => (s.map fun t : ℤ × Fin 4 × Fin 4 × Fin 4 × Fin 4 => t.1 • f t.2.1 t.2.2.1 t.2.2.2.1 t.2.2.2.2).sum) perms
  simp only [Multiset.map_map, Function.comp_def] at h
  refine Eq.trans h ?_
  simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.sum_cons, Multiset.map_singleton, Multiset.sum_singleton, one_smul, neg_smul, six]
  abel

end MathlibExt.PermFourSum
