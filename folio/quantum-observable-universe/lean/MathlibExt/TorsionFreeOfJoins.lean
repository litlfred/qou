import Mathlib.Algebra.Order.Group.OrderIso
import Mathlib.Order.Bounds.OrderIso
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.GroupTheory.OrderOfElement

/-!
# A group with a left-invariant order with joins has no torsion

If any two elements of a group have a least upper bound for a partial order that left multiplication preserves, then
`x ^ m = 1` with `m > 0` implies `x = 1`.

*Proof.* Let `d` be the least upper bound of the powers of `x`. They are finite in number, and multiplication by `x` permutes
them. So `x d = d`.

-- Ref: [dehornoy2004] P. Dehornoy, The group of fractions of a torsion free lcm monoid is torsion free, arXiv:math/0311327.
-/

set_option autoImplicit false

namespace MathlibExt

variable {α : Type*} [Group α] [PartialOrder α] [MulLeftMono α]

omit [Group α] [MulLeftMono α] in
theorem exists_isLUB_of_finite (h : ∀ a b : α, ∃ d, IsLUB {a, b} d) (S : Set α) (hS : S.Finite) (hne : S.Nonempty) :
    ∃ d, IsLUB S d := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact absurd hne Set.not_nonempty_empty
  | @insert a S _ _ ih =>
    rcases S.eq_empty_or_nonempty with rfl | hS
    · exact ⟨a, by rw [insert_empty_eq]; exact isLUB_singleton⟩
    · obtain ⟨d, hd⟩ := ih hS
      obtain ⟨e, he⟩ := h a d
      have hae : a ≤ e := he.1 (by simp)
      have hde : d ≤ e := he.1 (by simp)
      refine ⟨e, ?_, fun f hf => he.2 ?_⟩
      · rintro x (rfl | hx)
        · exact hae
        · exact (hd.1 hx).trans hde
      · rintro x (rfl | rfl)
        · exact hf (by simp)
        · exact hd.2 fun y hy => hf (by simp [hy])

/-- **No torsion.** -/
theorem eq_one_of_pow_eq_one_of_joins (h : ∀ a b : α, ∃ d, IsLUB {a, b} d) (x : α) (m : ℕ) (hm : 0 < m)
    (hx : x ^ m = 1) : x = 1 := by
  let S : Set α := (Subgroup.zpowers x : Set α)
  have ho : IsOfFinOrder x := isOfFinOrder_iff_pow_eq_one.2 ⟨m, hm, hx⟩
  have hfin : S.Finite := by
    show (Subgroup.zpowers x : Set α).Finite
    rw [← ho.powers_eq_zpowers]; exact ho.finite_powers
  obtain ⟨d, hd⟩ := exists_isLUB_of_finite h S hfin ⟨1, one_mem _⟩
  have h1 : (OrderIso.mulLeft x) '' S = S := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact mul_mem (Subgroup.mem_zpowers x) hz
    · intro hy
      exact ⟨x⁻¹ * y, mul_mem (inv_mem (Subgroup.mem_zpowers x)) hy, mul_inv_cancel_left x y⟩
  have h2 : IsLUB ((OrderIso.mulLeft x) '' S) (OrderIso.mulLeft x d) := (OrderIso.mulLeft x).isLUB_image'.2 hd
  rw [h1] at h2
  exact mul_eq_right.1 (h2.unique hd)

end MathlibExt
