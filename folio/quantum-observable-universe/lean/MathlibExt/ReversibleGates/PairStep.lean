import MathlibExt.ReversibleGates.Basic
import Mathlib.Data.Nat.Choose.Lucas
import Mathlib.Data.Finset.Powerset

/-!
# Gates over all pairs of a set of wires

Apply to one target wire a Toffoli gate for every pair of wires in a set `N`. If `k` wires of `N` hold `1`, the target is flipped
`k (k - 1) / 2` times, so it changes by the second binary digit of `k`. In the same way the gates over all sets of `2 ^ j` wires add
the binary digit `j` of `k`, by Lucas' theorem.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace MathlibExt.ReversibleGates

variable {ι : Type*} [DecidableEq ι]

/-- Apply the controlled gates of a list one after another; a gate is its set of controls and its target. -/
def run : List (Finset ι × ι) → (ι → Bool) → ι → Bool
  | [], x => x
  | g :: L, x => run L (gate g.1 g.2 x)

theorem run_append (L L' : List (Finset ι × ι)) (x : ι → Bool) : run (L ++ L') x = run L' (run L x) := by
  induction L generalizing x with
  | nil => rfl
  | cons g L ih => exact ih _

/-- Gates with one common target flip it as often as their control sets are full. -/
theorem run_same_target (t : ι) (L : List (Finset ι)) (x : ι → Bool) (h : ∀ S ∈ L, t ∉ S) :
    run (L.map fun S => (S, t)) x =
      fun u => if u = t then xor (x t) (decide (Odd (L.countP fun S => decide (∀ s ∈ S, x s = true)))) else x u := by
  induction L generalizing x with
  | nil =>
    funext u
    by_cases hu : u = t
    · subst hu; simp [run]
    · simp [run, hu]
  | cons S L ih =>
    have hS : t ∉ S := h S List.mem_cons_self
    have hc : ctrl S t x = decide (∀ s ∈ S, x s = true) :=
      decide_eq_decide.2 (forall_congr' fun s => forall_congr' fun hs =>
        ⟨fun k => k fun e => hS (e ▸ hs), fun k _ => k⟩)
    have hs : ∀ S' ∈ L, decide (∀ s ∈ S', gate S t x s = true) = decide (∀ s ∈ S', x s = true) := fun S' hS' =>
      decide_eq_decide.2 (forall_congr' fun s => forall_congr' fun hs => by
        rw [gate_apply, if_neg (fun e : s = t => h S' (List.mem_cons_of_mem _ hS') (e ▸ hs))])
    rw [List.map_cons, run, ih _ fun S' hS' => h S' (List.mem_cons_of_mem _ hS'), List.countP_cons,
      List.countP_congr fun S' hS' => by rw [hs S' hS']]
    funext u
    by_cases hu : u = t
    · subst hu
      rw [if_pos rfl, if_pos rfl, gate_apply, if_pos rfl, hc]
      by_cases hf : ∀ s ∈ S, x s = true
      · have hd : decide (∀ s ∈ S, x s = true) = true := decide_eq_true hf
        simp only [hd, if_true]
        rw [decide_eq_decide.2 Nat.odd_add_one, decide_not]
        cases x u <;> simp
      · have hd : decide (∀ s ∈ S, x s = true) = false := decide_eq_false hf
        simp only [hd, Bool.xor_false, Bool.false_eq_true, if_false, add_zero]
    · rw [if_neg hu, if_neg hu, gate_apply, if_neg hu]

/-- **Lucas for powers of two.** `k.choose (2 ^ j)` is odd exactly when the binary digit `j` of `k` is `1`. -/
theorem odd_choose_two_pow (j k : ℕ) : Odd (k.choose (2 ^ j)) ↔ k.testBit j = true := by
  induction j generalizing k with
  | zero => rw [pow_zero, Nat.choose_one_right, Nat.testBit_zero, decide_eq_true_iff, Nat.odd_iff]
  | succ j ih =>
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    have h := Choose.choose_modEq_choose_mod_mul_choose_div_nat (n := k) (k := 2 ^ (j + 1)) (p := 2)
    rw [pow_succ, Nat.mul_mod_left, Nat.choose_zero_right, one_mul, Nat.mul_div_cancel _ (by decide : 0 < 2)] at h
    rw [Nat.testBit_succ, ← ih, Nat.odd_iff, Nat.odd_iff, pow_succ, h]

/-- **The step over all sets of `2 ^ j` controls.** Whatever the order of the gates, the target changes by the binary digit `j` of the
number of live wires in `N`, and no other wire changes. For `j = 1` the gates are the Toffoli gates over all pairs. -/
theorem subset_step (N : Finset ι) {t : ι} (ht : t ∉ N) (j : ℕ) {L : List (Finset ι)} (hL : L.Nodup)
    (hm : ∀ S, S ∈ L ↔ S ⊆ N ∧ S.card = 2 ^ j) (x : ι → Bool) :
    run (L.map fun S => (S, t)) x =
      fun u => if u = t then xor (x t) ((N.filter fun s => x s = true).card.testBit j) else x u := by
  rw [run_same_target t L x fun S hS e => ht (((hm S).1 hS).1 e)]
  have hc : (L.countP fun S => decide (∀ s ∈ S, x s = true)) = (N.filter fun s => x s = true).card.choose (2 ^ j) := by
    rw [List.countP_eq_length_filter, ← List.toFinset_card_of_nodup (hL.filter _), ← Finset.card_powersetCard]
    congr 1
    ext S
    simp only [List.mem_toFinset, List.mem_filter, hm, decide_eq_true_eq, Finset.mem_powersetCard, Finset.subset_iff,
      Finset.mem_filter]
    exact ⟨fun h => ⟨fun s hs => ⟨h.1.1 hs, h.2 s hs⟩, h.1.2⟩, fun h => ⟨⟨fun s hs => (h.1 hs).1, h.2⟩, fun s hs => (h.1 hs).2⟩⟩
  funext u
  by_cases hu : u = t
  · rw [if_pos hu, if_pos hu, hc, decide_eq_decide.2 (odd_choose_two_pow j _), Bool.decide_eq_true]
  · rw [if_neg hu, if_neg hu]

end MathlibExt.ReversibleGates
