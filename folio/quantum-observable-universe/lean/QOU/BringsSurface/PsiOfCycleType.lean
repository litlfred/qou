/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.SubgroupsS5
import QOU.BringsSurface.BringSymmetryQuotientGenus
import QOU.BringsSurface.ChevalleyWeilS5

/-!
# The character of `std ⊗ sgn` on the cycle types and on the subgroups of `S₅`

* `psi_of_cycleType`: the values of `psi` on the seven cycle types. For a permutation `g ≠ 1` the number `2 - 2 psi g` is
  `6, 0, 2, 2, 0, 4` for the types `(12)`, `(123)`, `(12)(34)`, `(1234)`, `(123)(45)`, `(12345)`. These are the numbers of fixed points
  on Bring's surface.
* `sum_psi`: the sum of `psi` over a subgroup `H`. Every `H` is conjugate to one of 19 subgroups, and the sum is `fixedSum` of its row in
  `subgroupClasses`. It is `|H|` times the number `quotientGenus`.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.ChevalleyWeilS5

open Equiv QOU.Brings.SymmetryQuotientGenus

theorem psi_of_cycleType : ∀ g : Perm (Fin 5), (g.cycleType = 0 → g = 1 ∧ psi g = 4) ∧ (g.cycleType = {2} → psi g = -2) ∧
    (g.cycleType = {3} → psi g = 1) ∧ (g.cycleType = {2, 2} → psi g = 0) ∧ (g.cycleType = {4} → psi g = 0) ∧
    (g.cycleType = {3, 2} → psi g = 1) ∧ (g.cycleType = {5} → psi g = -1) := by
  decide +kernel

/-- The values of `psi` on the seven cycle types, in the order of `SubgroupsS5.types`. -/
def psiValue : Fin 7 → ℤ := ![4, -2, 0, 1, 1, 0, -1]

theorem psi_eq_sum : ∀ g : Perm (Fin 5), psi g = ∑ k, if g.cycleType = SubgroupsS5.types k then psiValue k else 0 := by
  decide +kernel

/-- The genus of the quotient of Bring's surface by the subgroup `i` in the list of 19. -/
def quotientGenus (i : Fin 19) : ℕ := [4, 2, 1, 2, 0, 1, 1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0].getD i 0

theorem psiValue_table : ∀ i : Fin 19, ∑ k, psiValue k * SubgroupsS5.table i k = (SubgroupsS5.ce i).length * quotientGenus i ∧
    ∑ k, psiValue k * SubgroupsS5.table i k = fixedSum (subgroupClasses.getD i (0, fun _ => 0)).2 := by
  decide +kernel

/-- The sum of the character over a subgroup, from the classification of the subgroups. -/
theorem sum_psi (H : Subgroup (Perm (Fin 5))) [Fintype H] {i : Fin 19} {x : Perm (Fin 5)}
    (h : ∀ σ, σ ∈ SubgroupsS5.rep i ↔ x * σ * x⁻¹ ∈ H) :
    ∑ g : H, psi g = Nat.card H * quotientGenus i ∧ ∑ g : H, psi g = fixedSum (subgroupClasses.getD i (0, fun _ => 0)).2 := by
  have h1 : ∑ g : H, psi g = ∑ k, psiValue k * SubgroupsS5.table i k := by
    rw [Finset.sum_congr rfl fun (g : H) _ => psi_eq_sum g.1, Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [← SubgroupsS5.count_rep_types, SubgroupsS5.count_eq_of_conj h, SubgroupsS5.count, Nat.card_eq_fintype_card,
      Fintype.card_subtype, ← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_comm]
  rw [h1, (psiValue_table i).2, ← SubgroupsS5.card_eq_of_conj h, SubgroupsS5.card_rep, ← (psiValue_table i).1]
  exact ⟨((psiValue_table i).2).symm, rfl⟩

end QOU.BringsSurface.ChevalleyWeilS5
