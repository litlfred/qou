import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.Module.BigOperators

/-!
# The branch mean of a block-additive quantity is linear in the block counts

Bean `qou-jsjv`. The atom word has averaged letters `½(σ + σ⁻¹)` in its nucleon blocks, so it names
a family of braids, one per choice of branch in each block, and not one braid. For each branch the
closure is a connected sum of block closures, and simplicial volume is additive under connected sum
(Gromov 1982, Soma 1981; cited, not formalised). So for each branch the volume is a sum of
block terms, but it is linear in the numbers of protons and neutrons only when equal blocks take
equal branches. The mean over branches is linear with no such condition:

* `sum_branches`: `Σ_b Σ_i v_i(b_i) = Σ_i c_i Σ_c v_i(c)`, with `c_i` the number of branches of the
  other blocks, for values in any additive commutative group and any finite branch sets;
* `branch_mean_two_species`: for `Z` blocks of one kind and `N` of another with `m` branches each,
  `m · Σ_b vol(b) = m^(Z+N) (Z Σ v_p + N Σ v_n)`, that is `mean = Z v̄_p + N v̄_n`.

The additivity of the volume over blocks is the hypothesis `hvol`. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.BranchMeanAdditive

open Finset

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {A : Type*} [AddCommMonoid A]

/-- Summing over all branches, each block sees its own branches once for every choice elsewhere. -/
theorem sum_branches {β : ι → Type*} [∀ i, Fintype (β i)] [∀ i, DecidableEq (β i)]
    (v : ∀ i, β i → A) :
    ∑ b : (∀ i, β i), ∑ i, v i (b i)
      = ∑ i, (∏ j ∈ univ.erase i, Fintype.card (β j)) • ∑ c, v i c := by
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [← sum_fiberwise (univ : Finset (∀ i, β i)) (fun b => b i), smul_sum]
  refine sum_congr rfl fun c _ => ?_
  have h1 : ∀ b ∈ (univ : Finset (∀ i, β i)).filter (fun b => b i = c), v i (b i) = v i c :=
    fun b hb => by rw [(mem_filter.1 hb).2]
  rw [sum_congr rfl h1, sum_const]
  congr 1
  have h2 : (univ : Finset (∀ i, β i)).filter (fun b => b i = c)
      = Fintype.piFinset (Function.update (fun j => (univ : Finset (β j))) i {c}) := by
    ext b
    simp only [mem_filter, mem_univ, true_and, Fintype.mem_piFinset]
    constructor
    · rintro rfl j
      rcases eq_or_ne j i with rfl | hj
      · simp
      · simp [Function.update_of_ne hj]
    · intro h; simpa using h i
  rw [h2, Fintype.card_piFinset, ← mul_prod_erase univ _ (mem_univ i)]
  simp only [Function.update_self, card_singleton, one_mul]
  exact prod_congr rfl fun j hj => by rw [Function.update_of_ne (ne_of_mem_erase hj), card_univ]

/-- **The branch mean is linear in `Z` and `N`.** Blocks `Fin Z ⊕ Fin N`, one branch set `β`, block
values `vp`, `vn`; `vol` is additive over blocks on every branch. -/
theorem branch_mean_two_species {β : Type*} [Fintype β] [DecidableEq β] (Z N : ℕ) (vp vn : β → A)
    (vol : (Fin Z ⊕ Fin N → β) → A)
    (hvol : ∀ b, vol b = ∑ i, vp (b (Sum.inl i)) + ∑ i, vn (b (Sum.inr i))) :
    Fintype.card β • ∑ b, vol b
      = Fintype.card β ^ (Z + N) • (Z • ∑ c, vp c + N • ∑ c, vn c) := by
  have h := sum_branches (ι := Fin Z ⊕ Fin N) (β := fun _ => β)
    (fun i c => Sum.elim (fun _ => vp c) (fun _ => vn c) i)
  simp only [Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr] at h
  rw [sum_congr rfl fun b _ => hvol b, h]
  have hc : ∀ i : Fin Z ⊕ Fin N, Fintype.card β * ∏ _j ∈ univ.erase i, Fintype.card β
      = Fintype.card β ^ (Z + N) := by
    intro i
    rw [mul_prod_erase univ (fun _ => Fintype.card β) (mem_univ i), prod_const, card_univ,
      Fintype.card_sum, Fintype.card_fin, Fintype.card_fin]
  simp only [smul_add, smul_sum (s := (univ : Finset (Fin _))), smul_smul, hc, sum_const, card_univ,
    Fintype.card_fin]
  rw [mul_comm Z, mul_comm N]

end QOU.MassTheory.BranchMeanAdditive
