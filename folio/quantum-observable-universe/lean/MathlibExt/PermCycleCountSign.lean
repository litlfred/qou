import MathlibExt.PermCycleCountSplice
import Mathlib.GroupTheory.Perm.Cycle.Type

/-!
# The cycle count and the sign of a permutation

The classes of `SameCycle f` are the cycles of `f` together with its fixed points:
`cycleCount f = #(cycle type of f) + #(fixed points of f)` (`cycleCount_eq`). With
`sign f = (−1)^(Σ cycle type + #cycle type)` this gives `sign f · (−1)^{cycleCount f} = (−1)^{|α|}`
(`sign_mul_neg_one_pow_cycleCount`): the sign of a permutation of `n` points is `(−1)^{n − c}`.
-/

namespace Equiv.Perm

variable {α : Type*} [DecidableEq α] [Fintype α]

/-- The class of `x`: its cycle when `x` is moved, the point itself when it is fixed. -/
noncomputable def cycleOrFixed (f : Perm α) (x : α) :
    {c // c ∈ f.cycleFactorsFinset} ⊕ Function.fixedPoints f :=
  if hx : x ∈ f.support then Sum.inl ⟨f.cycleOf x, cycleOf_mem_cycleFactorsFinset_iff.2 hx⟩
  else Sum.inr ⟨x, notMem_support.1 hx⟩

theorem cycleOrFixed_eq_of_sameCycle (f : Perm α) {x y : α} (h : SameCycle f x y) :
    cycleOrFixed f x = cycleOrFixed f y := by
  unfold cycleOrFixed
  by_cases hx : x ∈ f.support
  · have hy : y ∈ f.support := h.mem_support_iff.1 hx
    rw [dif_pos hx, dif_pos hy]
    congr 2
    exact h.cycleOf_eq
  · have hxy : x = y := h.eq_of_left (notMem_support.1 hx)
    subst hxy
    rfl

theorem cycleCount_eq (f : Perm α) :
    cycleCount f = Multiset.card f.cycleType + (Fintype.card α - f.cycleType.sum) := by
  let F : Quotient (SameCycle.setoid f) → {c // c ∈ f.cycleFactorsFinset} ⊕ Function.fixedPoints f :=
    Quotient.lift (cycleOrFixed f) fun _ _ h => cycleOrFixed_eq_of_sameCycle f h
  have hF : Function.Bijective F := by
    constructor
    · intro p p'
      induction p using Quotient.ind with
      | _ x =>
      induction p' using Quotient.ind with
      | _ y =>
      intro hxy
      change cycleOrFixed f x = cycleOrFixed f y at hxy
      apply Quotient.sound
      change SameCycle f x y
      unfold cycleOrFixed at hxy
      by_cases hx : x ∈ f.support <;> by_cases hy : y ∈ f.support
      · rw [dif_pos hx, dif_pos hy] at hxy
        have hc : f.cycleOf x = f.cycleOf y := congrArg Subtype.val (Sum.inl_injective hxy)
        have : y ∈ (f.cycleOf x).support := by
          rw [hc, mem_support_cycleOf_iff]
          exact ⟨SameCycle.refl _ _, hy⟩
        exact (mem_support_cycleOf_iff.1 this).1
      · rw [dif_pos hx, dif_neg hy] at hxy
        cases hxy
      · rw [dif_neg hx, dif_pos hy] at hxy
        cases hxy
      · rw [dif_neg hx, dif_neg hy] at hxy
        have : x = y := congrArg Subtype.val (Sum.inr_injective hxy)
        rw [this]
    · rintro (⟨c, hc⟩ | ⟨x, hx⟩)
      · have hcyc := (mem_cycleFactorsFinset_iff.1 hc).1
        obtain ⟨a, ha⟩ := hcyc.nonempty_support
        have hca : c = f.cycleOf a := cycle_is_cycleOf ha hc
        have hfa : a ∈ f.support := by
          rw [mem_support, ← (mem_cycleFactorsFinset_iff.1 hc).2 a ha]
          exact mem_support.1 ha
        refine ⟨⟦a⟧, ?_⟩
        change cycleOrFixed f a = _
        unfold cycleOrFixed
        rw [dif_pos hfa]
        congr 2
        exact hca.symm
      · have hx' : x ∉ f.support := notMem_support.2 hx
        refine ⟨⟦x⟧, ?_⟩
        change cycleOrFixed f x = _
        unfold cycleOrFixed
        rw [dif_neg hx']
  unfold cycleCount
  rw [Nat.card_eq_of_bijective F hF, Nat.card_sum, Nat.card_eq_fintype_card,
    Nat.card_eq_fintype_card, card_fixedPoints, Fintype.card_coe, cycleType_def, Multiset.card_map]
  rfl

/-- **The sign counts cycles**: `sign f · (−1)^{cycleCount f} = (−1)^{|α|}`. -/
theorem sign_mul_neg_one_pow_cycleCount (f : Perm α) :
    (sign f : ℤ) * (-1) ^ cycleCount f = (-1) ^ Fintype.card α := by
  have hle : f.cycleType.sum ≤ Fintype.card α := by
    rw [sum_cycleType]; exact Finset.card_le_univ _
  rw [cycleCount_eq, sign_of_cycleType]
  obtain ⟨r, hr⟩ : ∃ r, Fintype.card α = f.cycleType.sum + r := ⟨_, (Nat.add_sub_of_le hle).symm⟩
  rw [hr, Nat.add_sub_cancel_left]
  push_cast
  rw [← pow_add]
  rw [show f.cycleType.sum + Multiset.card f.cycleType + (Multiset.card f.cycleType + r)
      = (f.cycleType.sum + r) + 2 * Multiset.card f.cycleType by ring, pow_add, pow_mul]
  simp

end Equiv.Perm
