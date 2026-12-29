/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Algebra.Group.End

set_option autoImplicit false

/-!
# The groups `N(⟨σ⟩) / ⟨σ⟩`

`NormalizerQuotient.Quot σ` is the normaliser of the cyclic group of `σ`, modulo this group. For the group of a curve it acts on the
quotient of the curve by `σ`. It depends only on the conjugacy class of `σ`, and `PermFive.normalizer_table` gives it for the
permutations of five letters: S₃, V₄, V₄, C₂, C₂ and C₄ for the types (12), (123), (12)(34), (1234), (123)(45) and (12345).

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Proposition 4.1.
-/

open Equiv

namespace NormalizerQuotient

variable {G : Type*} [Group G]

/-- The group `N(⟨σ⟩) / ⟨σ⟩`. -/
abbrev Quot (σ : G) : Type _ := (Subgroup.normalizer (Subgroup.zpowers σ : Set G)) ⧸ (Subgroup.zpowers σ).subgroupOf (Subgroup.normalizer (Subgroup.zpowers σ : Set G))

/-- An isomorphism of groups gives an isomorphism of the groups `N(⟨σ⟩) / ⟨σ⟩`. -/
theorem nonempty_equiv_map {G' : Type*} [Group G'] (f : G ≃* G') (σ : G) : Nonempty (Quot σ ≃* Quot (f σ)) := by
  have hz : ∀ x, f x ∈ Subgroup.zpowers (f σ) ↔ x ∈ Subgroup.zpowers σ := fun x => by
    have : Subgroup.zpowers (f σ) = (Subgroup.zpowers σ).map f.toMonoidHom := by
      rw [MonoidHom.map_zpowers]; rfl
    rw [this]
    exact Subgroup.mem_map_equiv.trans (by rw [f.symm_apply_apply])
  have hn : ∀ x, x ∈ (Subgroup.normalizer (Subgroup.zpowers σ : Set G)) ↔ f x ∈ (Subgroup.normalizer (Subgroup.zpowers (f σ) : Set _)) := fun x => by
    rw [Subgroup.mem_normalizer_iff, Subgroup.mem_normalizer_iff]
    refine Iff.trans ?_ f.surjective.forall.symm
    refine forall_congr' fun y => ?_
    rw [← map_mul, ← map_inv, ← map_mul, hz, hz]
  let e : (Subgroup.normalizer (Subgroup.zpowers σ : Set G)) ≃* (Subgroup.normalizer (Subgroup.zpowers (f σ) : Set _)) :=
    (f.subgroupMap _).trans (MulEquiv.subgroupCongr (by
      ext x
      obtain ⟨x, rfl⟩ := f.surjective x
      rw [← hn]
      exact Subgroup.mem_map_equiv.trans (by rw [f.symm_apply_apply])))
  refine ⟨QuotientGroup.congr _ _ e ?_⟩
  ext x
  obtain ⟨x, rfl⟩ := e.surjective x
  exact Subgroup.mem_map_equiv.trans (by
    rw [e.symm_apply_apply, Subgroup.mem_subgroupOf, Subgroup.mem_subgroupOf]
    exact (hz x).symm)

/-- Conjugate elements have isomorphic groups `N(⟨σ⟩) / ⟨σ⟩`. -/
theorem nonempty_equiv_of_isConj {σ τ : G} (h : IsConj σ τ) : Nonempty (Quot σ ≃* Quot τ) := by
  obtain ⟨g, rfl⟩ := isConj_iff.1 h
  exact nonempty_equiv_map (MulAut.conj g) σ

/-- The order of `N(⟨σ⟩) / ⟨σ⟩`. -/
theorem card_mul (σ : G) : Nat.card (Quot σ) * orderOf σ = Nat.card (Subgroup.normalizer (Subgroup.zpowers σ : Set G)) := by
  rw [← Nat.card_zpowers, Subgroup.card_eq_card_quotient_mul_card_subgroup ((Subgroup.zpowers σ).subgroupOf (Subgroup.normalizer (Subgroup.zpowers σ : Set G)))]
  congr 1
  exact (Nat.card_congr (Subgroup.subgroupOfEquivOfLe Subgroup.le_normalizer).toEquiv).symm

theorem mem_normalizer_zpowers_iff [Finite G] {σ n : G} : n ∈ (Subgroup.normalizer (Subgroup.zpowers σ : Set G)) ↔ n * σ * n⁻¹ ∈ Subgroup.zpowers σ := by
  constructor
  · intro h; exact (Subgroup.mem_normalizer_iff.1 h σ).1 (Subgroup.mem_zpowers σ)
  · intro h
    have h1 : (Subgroup.zpowers σ).map (MulAut.conj n).toMonoidHom ≤ Subgroup.zpowers σ := by
      rw [MonoidHom.map_zpowers, Subgroup.zpowers_le]; exact h
    have h2 : (Subgroup.zpowers σ).map (MulAut.conj n).toMonoidHom = Subgroup.zpowers σ := by
      refine Subgroup.eq_of_le_of_card_ge h1 ?_
      rw [Subgroup.card_map_of_injective (MulAut.conj n).injective]
    refine Subgroup.mem_normalizer_iff.2 fun x => ?_
    conv_rhs => rw [← h2]
    exact (Subgroup.mem_map_equiv.trans (by simp [mul_assoc])).symm

end NormalizerQuotient

/-- Membership in the powers of a permutation of five letters, in a form that can be computed. -/
theorem mem_zpowers_perm_five {σ τ : Perm (Fin 5)} : τ ∈ Subgroup.zpowers σ ↔ ∃ i : Fin 6, σ ^ (i : ℕ) = τ := by
  have h : ∀ σ : Perm (Fin 5), ∃ n : Fin 6, σ ^ ((n : ℕ) + 1) = 1 := by decide +kernel
  constructor
  · intro ht
    obtain ⟨n, hn⟩ := h σ
    have h1 : 0 < (n : ℕ) + 1 := Nat.succ_pos _
    obtain ⟨m, rfl⟩ := (Submonoid.mem_powers_iff _ _).1 (mem_powers_iff_mem_zpowers.2 ht)
    refine ⟨⟨m % (n + 1), (Nat.mod_lt _ h1).trans_le (by omega)⟩, ?_⟩
    change σ ^ (m % (n + 1)) = σ ^ m
    conv_rhs => rw [← Nat.mod_add_div m (n + 1), pow_add, pow_mul, hn, one_pow, mul_one]
  · rintro ⟨i, rfl⟩; exact Subgroup.pow_mem _ (Subgroup.mem_zpowers σ) _

namespace PermFive

open NormalizerQuotient

/-- One permutation for each cycle type. -/
theorem exists_isConj {π : Perm (Fin 5)} (ρ : Perm (Fin 5)) (h : π.cycleType = ρ.cycleType) : IsConj ρ π :=
  Perm.isConj_iff_cycleType_eq.2 h.symm

theorem mem_normalizer {ρ n : Perm (Fin 5)} : n ∈ (Subgroup.normalizer (Subgroup.zpowers ρ : Set _)) ↔ ∃ i : Fin 6, ρ ^ (i : ℕ) = n * ρ * n⁻¹ := by
  rw [mem_normalizer_zpowers_iff, mem_zpowers_perm_five]

/-- The order of `N(⟨ρ⟩) / ⟨ρ⟩` from a count. -/
theorem card_quot {ρ : Perm (Fin 5)} {a b c : ℕ} (hb : orderOf ρ = b) (hb0 : 0 < b)
    (hc : Fintype.card {n : Perm (Fin 5) // ∃ i : Fin 6, ρ ^ (i : ℕ) = n * ρ * n⁻¹} = c) (h : c = a * b) : Nat.card (Quot ρ) = a := by
  have h1 := card_mul ρ
  rw [hb, Nat.card_congr (Equiv.subtypeEquivRight fun n => mem_normalizer (ρ := ρ) (n := n)),
    Nat.card_eq_fintype_card (α := {n : Perm (Fin 5) // ∃ i : Fin 6, ρ ^ (i : ℕ) = n * ρ * n⁻¹}), hc, h] at h1
  exact Nat.eq_of_mul_eq_mul_right hb0 h1

theorem mk_eq_one {ρ : Perm (Fin 5)} (n : (Subgroup.normalizer (Subgroup.zpowers ρ : Set _))) : (QuotientGroup.mk n : Quot ρ) = 1 ↔ ∃ i : Fin 6, ρ ^ (i : ℕ) = n.1 := by
  rw [QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf, mem_zpowers_perm_five]

/-- Four elements, each with square 1. -/
theorem klein {ρ : Perm (Fin 5)} (h4 : Nat.card (Quot ρ) = 4)
    (h2 : ∀ n : Perm (Fin 5), (∃ i : Fin 6, ρ ^ (i : ℕ) = n * ρ * n⁻¹) → ∃ i : Fin 6, ρ ^ (i : ℕ) = n ^ 2) :
    Nonempty (Quot ρ ≃* Multiplicative (ZMod 2 × ZMod 2)) := by
  haveI : IsKleinFour (Quot ρ) := ⟨h4, by
    refine Nat.dvd_antisymm ?_ ?_ |>.trans rfl
    · refine Monoid.exponent_dvd_of_forall_pow_eq_one fun x => ?_
      obtain ⟨n, rfl⟩ := QuotientGroup.mk_surjective x
      rw [← QuotientGroup.mk_pow, mk_eq_one]
      exact h2 n (mem_normalizer.1 n.2)
    · haveI : Finite (Quot ρ) := Nat.finite_of_card_ne_zero (by omega)
      haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
      obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := Quot ρ) 2 (by rw [h4]; norm_num)
      rw [← hx]; exact Monoid.order_dvd_exponent x⟩
  haveI : IsKleinFour (Multiplicative (ZMod 2 × ZMod 2)) := inferInstance
  exact IsKleinFour.nonempty_mulEquiv

/-- Two elements. -/
theorem cyclic_two {ρ : Perm (Fin 5)} (h : Nat.card (Quot ρ) = 2) : Nonempty (Quot ρ ≃* Multiplicative (ZMod 2)) := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  exact ⟨mulEquivOfPrimeCardEq h (by simp)⟩

/-- Four elements, one of them with a square that is not 1. -/
theorem cyclic_four {ρ : Perm (Fin 5)} (h4 : Nat.card (Quot ρ) = 4) (n : Perm (Fin 5)) (hn : ∃ i : Fin 6, ρ ^ (i : ℕ) = n * ρ * n⁻¹)
    (h2 : ¬ ∃ i : Fin 6, ρ ^ (i : ℕ) = n ^ 2) : Nonempty (Quot ρ ≃* Multiplicative (ZMod 4)) := by
  haveI : Finite (Quot ρ) := Nat.finite_of_card_ne_zero (by omega)
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let x : Quot ρ := QuotientGroup.mk ⟨n, mem_normalizer.2 hn⟩
  have h5 : ¬ x ^ 2 ^ 1 = 1 := fun h =>
    h2 ((mk_eq_one ((⟨n, mem_normalizer.2 hn⟩ : (Subgroup.normalizer (Subgroup.zpowers ρ : Set _))) ^ 2)).1 h)
  have h6 : x ^ 2 ^ (1 + 1) = 1 := by rw [show 2 ^ (1 + 1) = Nat.card (Quot ρ) by rw [h4]; norm_num]; exact pow_card_eq_one'
  haveI : IsCyclic (Quot ρ) := isCyclic_of_orderOf_eq_card x (by rw [orderOf_eq_prime_pow h5 h6, h4]; norm_num)
  exact ⟨mulEquivOfCyclicCardEq (by rw [h4]; simp)⟩

/-- The permutations of the last three letters. -/
def lastThree : Perm (Fin 3) →* Perm (Fin 5) :=
  ((finSumFinEquiv (m := 2) (n := 3)).permCongrHom.toMonoidHom.comp (Equiv.Perm.sumCongrHom (Fin 2) (Fin 3))).comp (MonoidHom.inr _ _)

theorem symmetric_three : Nonempty (Quot (swap (0 : Fin 5) 1) ≃* Perm (Fin 3)) := by
  have h6 : Nat.card (Quot (swap (0 : Fin 5) 1)) = 6 :=
    card_quot (c := 12) (Perm.IsSwap.orderOf ⟨0, 1, by decide, rfl⟩) two_pos (by decide +kernel) rfl
  have hn : ∀ s : Perm (Fin 3), ∃ i : Fin 6, swap (0 : Fin 5) 1 ^ (i : ℕ) = lastThree s * swap 0 1 * (lastThree s)⁻¹ := by decide +kernel
  have h1 : ∀ s : Perm (Fin 3), (∃ i : Fin 6, swap (0 : Fin 5) 1 ^ (i : ℕ) = lastThree s) → s = 1 := by decide +kernel
  let f : Perm (Fin 3) →* Quot (swap (0 : Fin 5) 1) :=
    (QuotientGroup.mk' _).comp (lastThree.codRestrict _ fun s => mem_normalizer.2 (hn s))
  have hf : Function.Injective f := (injective_iff_map_eq_one f).2 fun s hs => h1 s ((mk_eq_one _).1 hs)
  haveI : Finite (Quot (swap (0 : Fin 5) 1)) := Nat.finite_of_card_ne_zero (by omega)
  have hb : Function.Bijective f := (Nat.bijective_iff_injective_and_card f).2 ⟨hf, by rw [h6]; simp [Fintype.card_perm]; rfl⟩
  exact ⟨(MulEquiv.ofBijective f hb).symm⟩

theorem order_eq {ρ : Perm (Fin 5)} {n : ℕ} (hn : 0 < n) (h : ρ ^ n = 1) (h' : ∀ m : Fin n, 0 < (m : ℕ) → ρ ^ (m : ℕ) ≠ 1) :
    orderOf ρ = n := (orderOf_eq_iff hn).2 ⟨h, fun m hm h0 => h' ⟨m, hm⟩ h0⟩

/-- **The groups `N(⟨π⟩) / ⟨π⟩` of the permutations of five letters.** -/
theorem normalizer_table (π : Perm (Fin 5)) :
    (π.cycleType = {2} → Nonempty (Quot π ≃* Perm (Fin 3))) ∧
    (π.cycleType = {3} → Nonempty (Quot π ≃* Multiplicative (ZMod 2 × ZMod 2))) ∧
    (π.cycleType = {2, 2} → Nonempty (Quot π ≃* Multiplicative (ZMod 2 × ZMod 2))) ∧
    (π.cycleType = {4} → Nonempty (Quot π ≃* Multiplicative (ZMod 2))) ∧
    (π.cycleType = {3, 2} → Nonempty (Quot π ≃* Multiplicative (ZMod 2))) ∧
    (π.cycleType = {5} → Nonempty (Quot π ≃* Multiplicative (ZMod 4))) := by
  have key : ∀ (ρ : Perm (Fin 5)) {m : Multiset ℕ} {Q : Type} [Group Q], ρ.cycleType = m → Nonempty (Quot ρ ≃* Q) →
      π.cycleType = m → Nonempty (Quot π ≃* Q) := fun ρ m Q _ h1 h2 h3 => by
    obtain ⟨e⟩ := nonempty_equiv_of_isConj (exists_isConj ρ (h3.trans h1.symm))
    exact h2.map e.symm.trans
  refine ⟨key (swap 0 1) (by decide +kernel) symmetric_three,
    key (swap 0 1 * swap 1 2) (by decide +kernel) (klein (card_quot (b := 3) (c := 12) (order_eq (by norm_num) (by decide +kernel) (by decide +kernel))
      (by norm_num) (by decide +kernel) rfl) (by decide +kernel)),
    key (swap 0 1 * swap 2 3) (by decide +kernel) (klein (card_quot (b := 2) (c := 8) (order_eq (by norm_num) (by decide +kernel)
      (by decide +kernel)) (by norm_num) (by decide +kernel) rfl) (by decide +kernel)),
    key (swap 0 1 * swap 1 2 * swap 2 3) (by decide +kernel) (cyclic_two (card_quot (b := 4) (c := 8) (order_eq (by norm_num) (by decide +kernel)
      (by decide +kernel)) (by norm_num) (by decide +kernel) rfl)),
    key (swap 0 1 * swap 1 2 * swap 3 4) (by decide +kernel) (cyclic_two (card_quot (b := 6) (c := 12) (order_eq (by norm_num) (by decide +kernel)
      (by decide +kernel)) (by norm_num) (by decide +kernel) rfl)),
    key (finRotate 5) (by decide +kernel) (cyclic_four (card_quot (b := 5) (c := 20) (order_eq (by norm_num) (by decide +kernel)
      (by decide +kernel)) (by norm_num) (by decide +kernel) rfl) (swap 1 2 * swap 2 4 * swap 4 3) (by decide +kernel) (by decide +kernel))⟩

/-- The sizes of the conjugacy classes. -/
theorem class_table (π : Perm (Fin 5)) : ∀ r ∈ ([({2}, 10), ({3}, 20), ({2, 2}, 15), ({4}, 30), ({3, 2}, 20), ({5}, 24)] :
    List (Multiset ℕ × ℕ)), π.cycleType = r.1 → {τ | IsConj π τ}.ncard = r.2 := by
  have h : ∀ r ∈ ([({2}, 10), ({3}, 20), ({2, 2}, 15), ({4}, 30), ({3, 2}, 20), ({5}, 24)] : List (Multiset ℕ × ℕ)),
      (Finset.univ.filter fun τ : Perm (Fin 5) => τ.cycleType = r.1).card = r.2 := by decide +kernel
  intro r hr hπ
  rw [← h r hr, ← Set.ncard_coe_finset]
  congr 1
  ext τ
  rw [Set.mem_setOf_eq, Perm.isConj_iff_cycleType_eq, hπ, Finset.mem_coe, Finset.mem_filter]
  exact ⟨fun h => ⟨Finset.mem_univ _, h.symm⟩, fun h => h.2.symm⟩

end PermFive
