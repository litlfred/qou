/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.S5IntegralSplitting
import QOU.BringsSurface.PsiOfCycleType

set_option autoImplicit false

/-!
# The fixed vectors of the 19 classes of subgroups of `S₅` in the seven irreducible representations

`rank_table`: for a subgroup `H` conjugate to the representative `i`, the lattice of vectors of `W_r` fixed by `H` has the rank
`fixRank i r`. The column of `[2,1³]` is the genus of the quotient of Bring's surface by `H`, and the rows are pairwise different.
-/

namespace QOU.BraidKnotOctonion.S5Splitting

open Equiv Equiv.Perm MathlibExt QOU.Brings.S5CharacterDerivation SubgroupsS5 QOU.BringsSurface.ChevalleyWeilS5

/-- The ranks of the fixed lattices, in the order `[5], [1⁵], [4,1], [2,1³], [3,2], [2²,1], [3,1²]`. -/
def fixRank : Fin 19 → Fin 7 → ℕ :=
  ![![1, 1, 4, 4, 5, 5, 6], ![1, 1, 2, 2, 3, 3, 2], ![1, 0, 3, 1, 3, 2, 3], ![1, 1, 2, 2, 1, 1, 2], ![1, 0, 2, 0, 2, 1, 1],
    ![1, 1, 1, 1, 2, 2, 0], ![1, 0, 1, 1, 1, 2, 1], ![1, 1, 0, 0, 1, 1, 2], ![1, 0, 1, 1, 1, 0, 1], ![1, 0, 2, 0, 1, 0, 1],
    ![1, 1, 1, 1, 1, 1, 0], ![1, 0, 1, 0, 1, 1, 0], ![1, 1, 0, 0, 1, 1, 0], ![1, 0, 1, 0, 1, 0, 0], ![1, 1, 1, 1, 0, 0, 0],
    ![1, 0, 0, 0, 0, 1, 0], ![1, 0, 1, 0, 0, 0, 0], ![1, 1, 0, 0, 0, 0, 0], ![1, 0, 0, 0, 0, 0, 0]]

theorem sum_table : ∀ i : Fin 19, ∀ r : Fin 7, ∑ σ : Perm (Fin 5), (if code σ ∈ ce i then dchi r σ else 0) =
    ((ce i).length : ℤ) * fixRank i r := by decide +kernel

theorem rank_rep (i : Fin 19) (r : Fin 7) : Module.finrank ℤ (splitting.fixedInt (rep i) r) = fixRank i r := by
  haveI := Fintype.ofFinite (rep i)
  have h1 := splitting.card_mul_rank (rep i) r
  have h2 : ∑ h : rep i, splitting.chi r (h : Perm (Fin 5)) = ((ce i).length : ℤ) * fixRank i r := by
    rw [← sum_table i r, ← Finset.sum_filter]
    simp only [chi_eq]
    exact (Finset.sum_subtype _ (fun σ => by rw [Finset.mem_filter, mem_rep_iff]; simp) (fun σ => dchi r σ)).symm
  have h3 : (Fintype.card (rep i) : ℤ) = (ce i).length := by rw [← Nat.card_eq_fintype_card, card_rep]
  rw [h2, h3] at h1
  have h4 : ((ce i).length : ℤ) ≠ 0 := by rw [← h3]; exact_mod_cast Fintype.card_ne_zero
  exact_mod_cast mul_left_cancel₀ h4 h1

/-- **The table of the fixed vectors**, for every subgroup of `S₅`. -/
theorem rank_table {H : Subgroup (Perm (Fin 5))} {i : Fin 19} {x : Perm (Fin 5)} (h : ∀ σ, σ ∈ rep i ↔ x * σ * x⁻¹ ∈ H) (r : Fin 7) :
    Module.finrank ℤ (splitting.fixedInt H r) = fixRank i r := by
  rw [← rank_rep, splitting.rank_conj H x h]

theorem fixRank_genus : ∀ i : Fin 19, fixRank i 3 = quotientGenus i := by decide

theorem fixRank_injective : Function.Injective fixRank := by decide

theorem fixRank_index : ∀ i : Fin 19, (ce i).length * ∑ r, splitting.d r * fixRank i r = 120 := by decide

/-- The quotients of genus `0` or `1` miss some representation; those by `⟨(0 1)(2 3)⟩` and by a `3`-cycle, of genus `2`, miss none. -/
theorem fixRank_zero : (∀ i : Fin 19, quotientGenus i ≤ 1 → ∃ r, fixRank i r = 0) ∧ (∀ r, fixRank 1 r ≠ 0) ∧ (∀ r, fixRank 3 r ≠ 0) ∧
    quotientGenus 1 = 2 ∧ quotientGenus 3 = 2 := by decide

end QOU.BraidKnotOctonion.S5Splitting
