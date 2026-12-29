import Mathlib.GroupTheory.Perm.Cycle.Factors
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.GroupTheory.Perm.DomMulAct
import Mathlib.Tactic.Ring

/-!
# Reversing some of the cycles of a permutation

For a permutation `σ` and a set `T` with `σ T = T`, let `reverseOn σ T` be `σ⁻¹` on `T` and `σ`
off `T`. It is conjugate to `σ`, and the sign of the conjugating permutation is what matters:

* if all cycles of `σ` have length `≡ 1 mod 4`, an even permutation conjugates `σ` to
  `reverseOn σ T` (`exists_even_conj_reverseOn`);
* reversing one cycle of length `≡ 3 mod 4` is conjugation by an odd permutation
  (`exists_odd_conj_reverseOn`).
-/

set_option autoImplicit false

namespace LieCohomology

open Equiv Equiv.Perm Finset

/-- The sign of an involution. -/
theorem sign_of_mul_self {β : Type*} [Fintype β] [DecidableEq β] {f : Perm β} (hf : f * f = 1) :
    sign f = (-1) ^ (#f.support / 2) := by
  have h : ∀ n ∈ f.cycleType, n = 2 := fun n hn => by
    have h₁ : n ∣ 2 := (dvd_of_mem_cycleType hn).trans
      (orderOf_dvd_of_pow_eq_one (by rw [pow_two, hf]))
    have h₂ := two_le_of_mem_cycleType hn
    exact le_antisymm (Nat.le_of_dvd two_pos h₁) h₂
  have h' := Multiset.eq_replicate_card.mpr h
  rw [sign_of_cycleType, ← sum_cycleType, h', Multiset.sum_replicate, Multiset.card_replicate,
    smul_eq_mul, Nat.mul_div_cancel _ two_pos, pow_add, pow_mul']
  simp

/-- The sign of inversion on a group of odd order. -/
theorem sign_inv_group {H : Type*} [Group H] [Fintype H] [DecidableEq H]
    (hH : Odd (Fintype.card H)) :
    sign (Equiv.inv H) = (-1) ^ (Fintype.card H / 2) := by
  have h : (Equiv.inv H : Perm H).support = Finset.univ.erase 1 := by
    ext x
    simp only [mem_support, Equiv.inv_apply, Finset.mem_erase, Finset.mem_univ, and_true, ne_eq,
      not_iff_not]
    constructor
    · intro hx
      have h₁ : x ^ 2 = 1 := by rw [pow_two]; nth_rw 1 [← hx]; exact inv_mul_cancel x
      have h₂ : orderOf x ∣ 1 := by
        have := Nat.dvd_gcd (orderOf_dvd_of_pow_eq_one h₁) (orderOf_dvd_card (x := x))
        rwa [Nat.coprime_two_left.mpr hH] at this
      exact orderOf_eq_one_iff.mp (Nat.dvd_one.mp h₂)
    · rintro rfl; exact inv_one
  rw [sign_of_mul_self (by ext x; simp), h, Finset.card_erase_of_mem (Finset.mem_univ _),
    Finset.card_univ]
  obtain ⟨r, hr⟩ := hH
  rw [hr]
  congr 1
  omega

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- A cycle of odd length is conjugate to its inverse by a reflection of its support. -/
theorem exists_reflection {g : Perm α} (hg : g.IsCycle) (hodd : Odd #g.support) :
    ∃ τ : Perm α, τ.support ⊆ g.support ∧ sign τ = (-1) ^ (#g.support / 2) ∧
      τ * g * τ⁻¹ = g⁻¹ := by
  let e := hg.zpowersEquivSupport
  obtain ⟨y, he⟩ : ∃ y, ∀ n : ℤ, ((e ⟨g ^ n, n, rfl⟩ : g.support) : α) = (g ^ n) y :=
    ⟨_, fun _ => rfl⟩
  have hcard : Fintype.card (Subgroup.zpowers g) = #g.support := by
    rw [Fintype.card_congr e, Fintype.card_coe]
  refine ⟨(Equiv.inv (Subgroup.zpowers g)).extendDomain e, fun x hx => ?_, ?_, ?_⟩
  · by_contra h
    exact mem_support.mp hx (Perm.extendDomain_apply_not_subtype _ _ h)
  · rw [Perm.sign_extendDomain, sign_inv_group (by rw [hcard]; exact hodd), hcard]
  · rw [mul_inv_eq_iff_eq_mul]
    ext x
    rw [Perm.mul_apply, Perm.mul_apply]
    by_cases hx : x ∈ g.support
    · obtain ⟨⟨_, n, rfl⟩, hn⟩ := e.surjective ⟨x, hx⟩
      have hx' : x = (e ⟨g ^ n, n, rfl⟩ : g.support) := (congrArg Subtype.val hn).symm
      have h₁ : g x = (e ⟨g ^ (n + 1), n + 1, rfl⟩ : g.support) := by
        rw [hx', he, he, add_comm, zpow_add, zpow_one, Perm.mul_apply]
      rw [h₁, hx', Perm.extendDomain_apply_image, Perm.extendDomain_apply_image]
      have h₂ : ∀ m : ℤ, (Equiv.inv (Subgroup.zpowers g)) ⟨g ^ m, m, rfl⟩ = ⟨g ^ (-m), -m, rfl⟩ :=
        fun m => Subtype.ext (zpow_neg g m).symm
      rw [h₂, h₂, he, he, neg_add_rev, zpow_add, zpow_neg_one, Perm.mul_apply]
    · have h₁ : g x = x := notMem_support.mp hx
      rw [h₁, Perm.extendDomain_apply_not_subtype _ _ hx]
      exact (Perm.inv_eq_iff_eq.mpr h₁.symm).symm

/-- `σ⁻¹` on `T` and `σ` off `T`. -/
def reverseOn (σ : Perm α) (T : Finset α) (hT : ∀ a, σ a ∈ T ↔ a ∈ T) : Perm α where
  toFun a := if a ∈ T then σ⁻¹ a else σ a
  invFun a := if a ∈ T then σ a else σ⁻¹ a
  left_inv a := by
    have h : σ.symm a ∈ T ↔ a ∈ T := by rw [← hT, Equiv.apply_symm_apply]
    by_cases ha : a ∈ T
    · simp [ha, h, Equiv.Perm.inv_def]
    · simp [ha, hT, Equiv.Perm.inv_def]
  right_inv a := by
    have h : σ.symm a ∈ T ↔ a ∈ T := by rw [← hT, Equiv.apply_symm_apply]
    by_cases ha : a ∈ T
    · simp [ha, hT, Equiv.Perm.inv_def]
    · simp [ha, h, Equiv.Perm.inv_def]

omit [Fintype α] in
theorem reverseOn_apply (σ : Perm α) (T : Finset α) (hT : ∀ a, σ a ∈ T ↔ a ∈ T) (a : α) :
    reverseOn σ T hT a = if a ∈ T then σ⁻¹ a else σ a := rfl

omit [Fintype α] in
theorem reverseOn_mul {σ ρ : Perm α} (h : Disjoint σ ρ) (T : Finset α)
    (h₁ : ∀ a, σ a ∈ T ↔ a ∈ T) (h₂ : ∀ a, ρ a ∈ T ↔ a ∈ T) (h₃ : ∀ a, (σ * ρ) a ∈ T ↔ a ∈ T) :
    reverseOn (σ * ρ) T h₃ = reverseOn σ T h₁ * reverseOn ρ T h₂ := by
  ext a
  have hc : σ * ρ = ρ * σ := h.commute.eq
  have hi : ρ⁻¹ a ∈ T ↔ a ∈ T := by rw [← h₂, Equiv.Perm.inv_def, Equiv.apply_symm_apply]
  rw [Perm.mul_apply, reverseOn_apply, reverseOn_apply, reverseOn_apply]
  by_cases ha : a ∈ T
  · rw [if_pos ha, if_pos ha, if_pos (hi.mpr ha), hc, mul_inv_rev, Perm.mul_apply]
  · rw [if_neg ha, if_neg ha, if_neg (fun h => ha ((h₂ a).mp h)), Perm.mul_apply]

/-- **Reversing cycles of length `≡ 1 mod 4` is conjugation by an even permutation.** -/
theorem exists_even_conj_reverseOn (σ : Perm α) (h4 : ∀ k ∈ σ.cycleType, k % 4 = 1)
    (T : Finset α) (hT : ∀ a, σ a ∈ T ↔ a ∈ T) :
    ∃ τ : Perm α, sign τ = 1 ∧ τ * σ * τ⁻¹ = reverseOn σ T hT := by
  suffices ∃ τ : Perm α, τ.support ⊆ σ.support ∧ sign τ = 1 ∧ τ * σ * τ⁻¹ = reverseOn σ T hT by
    obtain ⟨τ, -, h⟩ := this
    exact ⟨τ, h⟩
  induction σ using cycle_induction_on with
  | base_one => exact ⟨1, by simp, by simp, by ext a; simp [reverseOn_apply]⟩
  | base_cycles σ hσ =>
    obtain ⟨x, hx, hxy⟩ := id hσ
    have hk : #σ.support % 4 = 1 := h4 _ (by rw [hσ.cycleType]; simp)
    have hz : ∀ (n : ℤ) (a : α), (σ ^ n) a ∈ T ↔ a ∈ T := by
      intro n
      induction n with
      | zero => intro a; simp
      | succ n ih => intro a; rw [zpow_add_one, Perm.mul_apply, ih, hT]
      | pred n ih =>
        intro a
        rw [zpow_sub_one, Perm.mul_apply, ih, ← hT, Equiv.Perm.inv_def, Equiv.apply_symm_apply]
    by_cases hxT : x ∈ T
    · obtain ⟨τ, hs, hsgn, hτ⟩ := exists_reflection hσ (Nat.odd_iff.mpr (by omega))
      refine ⟨τ, hs, ?_, ?_⟩
      · rw [hsgn]
        exact Even.neg_one_pow (Nat.even_iff.mpr (by omega))
      · rw [hτ]
        ext a
        rw [reverseOn_apply]
        by_cases ha : σ a = a
        · rw [ha, Perm.inv_eq_iff_eq.mpr ha.symm]; simp
        · obtain ⟨n, hn⟩ := hxy ha
          rw [if_pos (by rw [← hn, hz]; exact hxT)]
    · refine ⟨1, by simp, by simp, ?_⟩
      ext a
      rw [reverseOn_apply]
      by_cases ha : σ a = a
      · rw [Perm.inv_eq_iff_eq.mpr ha.symm]; simp [ha]
      · obtain ⟨n, hn⟩ := hxy ha
        rw [if_neg (by rw [← hn, hz]; exact hxT)]; simp
  | induction_disjoint σ ρ hd hσ ih₁ ih₂ =>
    rw [hd.cycleType_mul] at h4
    have h₁ : ∀ a, σ a ∈ T ↔ a ∈ T := fun a => by
      rcases hd a with h | h
      · rw [h]
      · have := hT a; rwa [Perm.mul_apply, h] at this
    have h₂ : ∀ a, ρ a ∈ T ↔ a ∈ T := fun a => by
      rcases hd (ρ a) with h | h
      · have := hT a; rwa [Perm.mul_apply, h] at this
      · rw [ρ.injective h]
    obtain ⟨τ₁, s₁, e₁, c₁⟩ := ih₁ (fun k hk => h4 k (Multiset.mem_add.mpr (Or.inl hk))) h₁
    obtain ⟨τ₂, s₂, e₂, c₂⟩ := ih₂ (fun k hk => h4 k (Multiset.mem_add.mpr (Or.inr hk))) h₂
    have hds := hd.disjoint_support
    have d₁ : Commute τ₁ ρ := (disjoint_iff_disjoint_support.mpr (hds.mono_left s₁)).commute
    have d₂ : Commute τ₂ σ :=
      (disjoint_iff_disjoint_support.mpr (hds.symm.mono_left s₂)).commute
    have d₃ : Commute τ₁ τ₂ := (disjoint_iff_disjoint_support.mpr (hds.mono s₁ s₂)).commute
    refine ⟨τ₁ * τ₂, ?_, by rw [sign_mul, e₁, e₂, one_mul], ?_⟩
    · refine (support_mul_le _ _).trans ?_
      rw [hd.support_mul]
      exact Finset.union_subset_union s₁ s₂
    · rw [reverseOn_mul hd T h₁ h₂ hT, ← c₁, ← c₂]
      have a₁ : τ₂ * σ = σ * τ₂ := d₂.eq
      have a₂ : τ₂⁻¹ * τ₁⁻¹ = τ₁⁻¹ * τ₂⁻¹ := by rw [← mul_inv_rev, d₃.eq, mul_inv_rev]
      have a₃ : τ₂ * ρ * τ₁⁻¹ = τ₁⁻¹ * (τ₂ * ρ) :=
        ((d₃.symm.mul_left d₁.symm).inv_right).eq
      calc τ₁ * τ₂ * (σ * ρ) * (τ₁ * τ₂)⁻¹
          = τ₁ * (τ₂ * σ) * ρ * (τ₂⁻¹ * τ₁⁻¹) := by simp only [mul_inv_rev, mul_assoc]
        _ = τ₁ * σ * (τ₂ * ρ * τ₁⁻¹) * τ₂⁻¹ := by rw [a₁, a₂]; simp only [mul_assoc]
        _ = _ := by rw [a₃]; simp only [mul_assoc]

/-- **Reversing one cycle of length `≡ 3 mod 4` is conjugation by an odd permutation.** -/
theorem exists_odd_conj_reverseOn (σ : Perm α) {k : ℕ} (hk : k ∈ σ.cycleType) (h3 : k % 4 = 3) :
    ∃ (T : Finset α) (hT : ∀ a, σ a ∈ T ↔ a ∈ T) (τ : Perm α),
      sign τ = -1 ∧ τ * σ * τ⁻¹ = reverseOn σ T hT := by
  obtain ⟨g, ρ, rfl, hd, hg, rfl⟩ := mem_cycleType_iff.mp hk
  have hds := hd.disjoint_support
  have h₁ : ∀ a, g a ∈ g.support ↔ a ∈ g.support := fun a => apply_mem_support
  have h₂ : ∀ a, ρ a ∈ g.support ↔ a ∈ g.support := fun a => by
    by_cases ha : a ∈ ρ.support
    · exact iff_of_false (Finset.disjoint_right.mp hds (apply_mem_support.mpr ha))
        (Finset.disjoint_right.mp hds ha)
    · rw [notMem_support.mp ha]
  have h₃ : ∀ a, (g * ρ) a ∈ g.support ↔ a ∈ g.support := fun a => by
    rw [Perm.mul_apply, h₁, h₂]
  obtain ⟨τ, hs, hsgn, hτ⟩ := exists_reflection hg (Nat.odd_iff.mpr (by omega))
  have d : Commute τ ρ := (disjoint_iff_disjoint_support.mpr (hds.mono_left hs)).commute
  refine ⟨g.support, h₃, τ, ?_, ?_⟩
  · rw [hsgn]
    exact Odd.neg_one_pow (Nat.odd_iff.mpr (by omega))
  · rw [reverseOn_mul hd _ h₁ h₂ h₃]
    have e₁ : reverseOn g g.support h₁ = τ * g * τ⁻¹ := by
      rw [hτ]; ext a
      rw [reverseOn_apply]
      split_ifs with ha
      · rfl
      · rw [notMem_support.mp ha, Perm.inv_eq_iff_eq.mpr (notMem_support.mp ha).symm]
    have e₂ : reverseOn ρ g.support h₂ = ρ := by
      ext a
      rw [reverseOn_apply]
      split_ifs with ha
      · have := notMem_support.mp (Finset.disjoint_left.mp hds ha)
        rw [this, Perm.inv_eq_iff_eq.mpr this.symm]
      · rfl
    rw [e₁, e₂, mul_assoc, mul_assoc, mul_assoc, mul_assoc, d.symm.inv_right.eq]

/-- The number of sets `T` with `σ T = T`. -/
def numInvariant (σ : Perm α) : ℕ := #{T : Finset α | ∀ a, σ a ∈ T ↔ a ∈ T}

/-- The number of sets `T` with `σ T = T` is a power of `2`. -/
theorem exists_numInvariant_eq (σ : Perm α) : ∃ r : ℕ, numInvariant σ = 2 ^ r := by
  let Q := Quotient (SameCycle.setoid σ)
  have : DecidableRel (SameCycle σ) := inferInstance
  have : Fintype Q := @Quotient.fintype _ _ (SameCycle.setoid σ) this
  have : DecidableEq Q := @Quotient.decidableEq _ (SameCycle.setoid σ) ‹DecidableRel (SameCycle σ)›
  have hz : ∀ (T : Finset α), (∀ a, σ a ∈ T ↔ a ∈ T) → ∀ (n : ℤ) (a : α),
      (σ ^ n) a ∈ T ↔ a ∈ T := by
    intro T hT n
    induction n with
    | zero => intro a; simp
    | succ n ih => intro a; rw [zpow_add_one, Perm.mul_apply, ih, hT]
    | pred n ih => intro a; rw [zpow_sub_one, Perm.mul_apply, ih, ← hT, Equiv.Perm.inv_def, Equiv.apply_symm_apply]
  refine ⟨Fintype.card Q, ?_⟩
  rw [numInvariant, ← Fintype.card_finset, ← Finset.card_univ]
  refine Finset.card_nbij' (fun T => T.image fun a => (Quotient.mk _ a : Q))
    (fun U => Finset.univ.filter fun a => (Quotient.mk _ a : Q) ∈ U) (fun _ _ => Finset.mem_coe.mpr (Finset.mem_univ _))
    (fun U _ => ?_) (fun T hT => ?_) fun U _ => ?_
  · simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_setOf_eq, Finset.mem_filter]
    intro a
    have : (Quotient.mk _ (σ a) : Q) = Quotient.mk _ a :=
      Quotient.sound ((sameCycle_apply_left (f := σ)).mpr (SameCycle.refl _ _))
    rw [this]
  · have hT' : ∀ a, σ a ∈ T ↔ a ∈ T := by simpa using hT
    ext a
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
    refine ⟨?_, fun h => ⟨a, h, rfl⟩⟩
    rintro ⟨a', ha', h⟩
    obtain ⟨n, hn⟩ : SameCycle σ a' a := Quotient.exact h
    rw [← hn, hz T hT']; exact ha'
  · ext q
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
    refine ⟨?_, fun h => ?_⟩
    · rintro ⟨a, ha, rfl⟩; exact ha
    · obtain ⟨a, rfl⟩ := Quotient.exists_rep q
      exact ⟨a, h, rfl⟩

end LieCohomology
