/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.Tactic.IntervalCases

/-!
# Cyclic Subgroup Cardinalities and Element Orders of `A₅` & `S₅`

Pure finite-group-theory core of `QOU.RiemannSurface.GermStabiliserCyclic` (`qou-m1bg`,
`qou-dk7p`): cyclic subgroup cardinality transfer (`exists_orderOf_eq_card`,
`card_mem_of_isCyclic`, `orderOf_mem_of_mulEquiv`) and kernel-verified element-order bounds for
`S₅` (`{1..6}`) and `A₅` (`{1,2,3,5}`). Cartan's analytic germ linearizer (`GermAction`) lives in
`QOU/Transcendental/MathlibExt/GermStabiliserCyclicReal.lean`.

Ref: [farkas-kra1992] Farkas–Kra, *Riemann Surfaces*, §III.7.7.
TODO upstream: `Mathlib.GroupTheory.SpecificGroups.Alternating` — `A₅` / `S₅` element orders.
-/

set_option autoImplicit false

namespace QOU.RiemannSurface.GermStabiliserCyclic

/-! ## From cyclic stabilisers to the `hstab` hypotheses -/

/-- A cyclic subgroup of `Γ` has cardinality equal to the order of some element of `Γ`. -/
theorem exists_orderOf_eq_card {Γ : Type*} [Group Γ] (H : Subgroup Γ) [Fintype H]
    [IsCyclic H] : ∃ x : Γ, orderOf x = Fintype.card H := by
  obtain ⟨y, hy⟩ := IsCyclic.exists_generator (α := H)
  refine ⟨(y : Γ), ?_⟩
  rw [Subgroup.orderOf_coe]
  rw [orderOf_eq_card_of_forall_mem_zpowers hy, Nat.card_eq_fintype_card]

/-- If every element of `Γ` has order in `S`, every cyclic subgroup has cardinality in `S`. -/
theorem card_mem_of_isCyclic {Γ : Type*} [Group Γ] (S : Set ℕ)
    (hS : ∀ x : Γ, orderOf x ∈ S) (H : Subgroup Γ) [Fintype H] [IsCyclic H] :
    Fintype.card H ∈ S := by
  obtain ⟨x, hx⟩ := exists_orderOf_eq_card H
  exact hx ▸ hS x

/-- Element orders transfer along a group isomorphism. -/
theorem orderOf_mem_of_mulEquiv {Γ Δ : Type*} [Group Γ] [Group Δ] (e : Γ ≃* Δ) (S : Set ℕ)
    (hS : ∀ y : Δ, orderOf y ∈ S) (x : Γ) : orderOf x ∈ S := by
  rw [← MulEquiv.orderOf_eq e x]; exact hS _

/-! ### Element orders of `S₅` and `A₅` (kernel `decide`) -/

set_option maxRecDepth 100000 in
/-- Every permutation of five letters satisfies `σ⁴ = 1`, `σ⁵ = 1` or `σ⁶ = 1`. -/
theorem perm_five_pow (σ : Equiv.Perm (Fin 5)) : σ ^ 4 = 1 ∨ σ ^ 5 = 1 ∨ σ ^ 6 = 1 := by
  revert σ; decide +kernel

set_option maxRecDepth 100000 in
/-- Every even permutation of five letters satisfies `σ² = 1`, `σ³ = 1` or `σ⁵ = 1`. -/
theorem even_perm_five_pow (σ : Equiv.Perm (Fin 5)) (hσ : Equiv.Perm.sign σ = 1) :
    σ ^ 2 = 1 ∨ σ ^ 3 = 1 ∨ σ ^ 5 = 1 := by
  revert σ; decide +kernel

/-- The element orders of `S₅` lie in `{1, …, 6}`. -/
theorem perm_five_orderOf (σ : Equiv.Perm (Fin 5)) :
    orderOf σ ∈ ({1, 2, 3, 4, 5, 6} : Set ℕ) := by
  rcases perm_five_pow σ with h | h | h <;>
  · have hd := orderOf_dvd_of_pow_eq_one h
    have hle := Nat.le_of_dvd (by norm_num) hd
    interval_cases (orderOf σ) <;> simp_all

/-- The element orders of `A₅` lie in `{1, 2, 3, 5}`. -/
theorem alternatingGroup_five_orderOf (σ : alternatingGroup (Fin 5)) :
    orderOf σ ∈ ({1, 2, 3, 5} : Set ℕ) := by
  rw [← Subgroup.orderOf_coe]
  rcases even_perm_five_pow σ (Equiv.Perm.mem_alternatingGroup.1 σ.2) with h | h | h <;>
  · have hd := orderOf_dvd_of_pow_eq_one h
    have hle := Nat.le_of_dvd (by norm_num) hd
    interval_cases (orderOf (σ : Equiv.Perm (Fin 5))) <;> simp_all

/-- **`hstabA` from cyclicity.** If `Γ ≅ A₅`, every cyclic subgroup of `Γ` (in particular a
point stabiliser, once M1b + the chart step make it cyclic) has order `1`, `2`, `3` or `5` —
the disjunction `hstabA` of `genus_eq_four_of_cellular`. -/
theorem card_cyclic_of_A5 {Γ : Type*} [Group Γ] (e : Γ ≃* alternatingGroup (Fin 5))
    (H : Subgroup Γ) [Fintype H] [IsCyclic H] :
    Fintype.card H = 1 ∨ Fintype.card H = 2 ∨ Fintype.card H = 3 ∨ Fintype.card H = 5 := by
  have := card_mem_of_isCyclic _ (orderOf_mem_of_mulEquiv e _ alternatingGroup_five_orderOf) H
  simpa using this

/-- **`hstabS` from cyclicity.** If `Γ ≅ S₅`, every cyclic subgroup of `Γ` has order in
`{1, …, 6}` — the disjunction `hstabS` of `genus_eq_four_of_cellular`. -/
theorem card_cyclic_of_S5 {Γ : Type*} [Group Γ] (e : Γ ≃* Equiv.Perm (Fin 5))
    (H : Subgroup Γ) [Fintype H] [IsCyclic H] :
    Fintype.card H = 1 ∨ Fintype.card H = 2 ∨ Fintype.card H = 3 ∨ Fintype.card H = 4
      ∨ Fintype.card H = 5 ∨ Fintype.card H = 6 := by
  have := card_mem_of_isCyclic _ (orderOf_mem_of_mulEquiv e _ perm_five_orderOf) H
  simpa using this

end QOU.RiemannSurface.GermStabiliserCyclic
