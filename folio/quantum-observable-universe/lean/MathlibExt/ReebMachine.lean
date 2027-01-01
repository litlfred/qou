import MathlibExt.ReebReturnMap
import MathlibExt.TapeBlocks

/-!
# A partial iteration stops or goes on for ever

Used for the machine run by a Reeb flow in `QOU/Transcendental/MathlibExt/ReebFlow/Machine/`.
-/

set_option autoImplicit false

open Set Turing StateTransition

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.ReebSphere MathlibExt.ReversibleTape MathlibExt.TapeBlocks

/-- Either the iteration of a partial map stops after finitely many steps, or it goes on for ever. -/
theorem dom_or {σ : Type*} (f : σ → Option σ) (x : σ) :
    (∃ (P : ℕ → σ) (n : ℕ), P 0 = x ∧ (∀ k < n, f (P k) = some (P (k + 1))) ∧ f (P n) = none ∧
      (StateTransition.eval f x).Dom) ∨
    ∃ P : ℕ → σ, P 0 = x ∧ (∀ k, f (P k) = some (P (k + 1))) ∧ ¬ (StateTransition.eval f x).Dom := by
  let P : ℕ → σ := fun k => (fun y => (f y).getD y)^[k] x
  have hs : ∀ k, f (P k) ≠ none → f (P k) = some (P (k + 1)) := fun k hk => by
    obtain ⟨y, hy⟩ := Option.ne_none_iff_exists'.1 hk
    simp only [P, Function.iterate_succ_apply'] at hy ⊢
    simp [hy]
  haveI : DecidablePred fun n => f (P n) = none := fun n =>
    decidable_of_iff ((f (P n)).isNone = true) Option.isNone_iff_eq_none
  by_cases h : ∃ n, f (P n) = none
  · have hn : ∀ k < Nat.find h, f (P k) = some (P (k + 1)) := fun k hk => hs k (Nat.find_min h hk)
    refine Or.inl ⟨P, Nat.find h, rfl, hn, Nat.find_spec h, ?_⟩
    have : ∀ k ≤ Nat.find h, Reaches f x (P k) := fun k => by
      induction k with
      | zero => exact fun _ => Relation.ReflTransGen.refl
      | succ k ih => exact fun hk => (ih (by omega)).tail (hn k (by omega))
    exact Part.dom_iff_mem.2 ⟨P (Nat.find h), mem_eval.2 ⟨this _ le_rfl, Nat.find_spec h⟩⟩
  · push_neg at h
    refine Or.inr ⟨P, rfl, fun k => hs k (h k), fun hd => ?_⟩
    obtain ⟨b, hb⟩ := Part.dom_iff_mem.1 hd
    obtain ⟨h1, h2⟩ := mem_eval.1 hb
    have : ∃ k, P k = b := by
      clear h2 hb
      induction h1 with
      | refl => exact ⟨0, rfl⟩
      | tail _ h3 ih =>
        obtain ⟨k, rfl⟩ := ih
        exact ⟨k + 1, Option.some.inj ((hs k (h k)).symm.trans h3)⟩
    obtain ⟨k, rfl⟩ := this
    exact h k h2

end MathlibExt.SliceFlow
