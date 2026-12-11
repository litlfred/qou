/-
  Chain-local constraint problems are solved by one left-to-right pass.

  A configuration of a chain of length `N` is a list `l : List α` of choices.
  A feasibility predicate is *2-local* when it is the conjunction of a site
  predicate `site` on every entry and a pair predicate `pair` on every
  adjacent pair (`List.IsChain pair l`).  The cost is additive,
  `∑ x ∈ l, c x`.

  For such problems the minimum total cost over feasible configurations is
  computed by the dynamic programme

    `V 0 b       = c b`                                   if `site b`,
    `V (j+1) b   = c b + min { V j a | pair a b }`        if `site b`,

  (`⊤` when infeasible), iterated `N - 1` times and finished by `min_b`.
  Each step evaluates `pair a b` for every `(a, b)`, i.e. `|α|²` pair
  evaluations per step, against `|α|^N` configurations for brute force.

  The last section is the concrete instance of a bond alphabet `{1,2,3}`
  with pair predicate `m = 2 ∨ m' = 2`: its feasible bond sequences are
  exactly the words accepted by a two-state automaton whose state records
  whether the last bond read was `2`.

  General mathematics only: no measured number enters any statement.

  Ref: [leitner2026] thread "Try polytope methods for three particles".
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.ENat.Lattice
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Order.Interval.Finset.Nat

namespace QOU.Confinement.ChainLocalDP

open Finset

noncomputable section

section Generic

variable {α : Type*} (site : α → Prop) (pair : α → α → Prop) (c : α → ℕ)

/-- A configuration is feasible for the 2-local problem `(site, pair)` when every
entry satisfies `site` and every adjacent pair satisfies `pair`. -/
def Feasible (l : List α) : Prop :=
  (∀ x ∈ l, site x) ∧ List.IsChain pair l

/-- Additive cost of a configuration. -/
def cost (l : List α) : ℕ := (l.map c).sum

variable [Fintype α] [DecidablePred site] [DecidableRel pair]

/-- Initial DP value: cost of the length-one configuration `[b]`, `⊤` if infeasible. -/
def initV : α → ℕ∞ := fun b => if site b then (c b : ℕ∞) else ⊤

/-- One left-to-right DP step: extend by the next entry `b`, minimising over all
predecessors `a` with `pair a b`. -/
def stepV (V : α → ℕ∞) : α → ℕ∞ := fun b =>
  if site b then (c b : ℕ∞) + (univ.filter (fun a => pair a b)).inf V else ⊤

/-- The DP table after `j` steps, as a fold (iteration) of `stepV` over the length.
`dpV j b` is the optimal cost of a feasible configuration of length `j+1`
ending in `b`. -/
def dpV (j : ℕ) : α → ℕ∞ := (stepV site pair c)^[j] (initV site c)

/-- Optimum predicted by the DP for chains of length `N`. -/
def dpMin : ℕ → ℕ∞
  | 0 => 0
  | N + 1 => univ.inf (dpV site pair c N)

theorem dpV_zero (b : α) : dpV site pair c 0 b = initV site c b := rfl

theorem dpV_succ (j : ℕ) (b : α) :
    dpV site pair c (j + 1) b = stepV site pair c (dpV site pair c j) b := by
  simp only [dpV, Function.iterate_succ_apply']

omit [Fintype α] [DecidablePred site] [DecidableRel pair] in
/-- Feasibility of a reversed configuration: the head is the LAST entry. -/
private lemma feasible_reverse_cons_iff (b : α) (t : List α) :
    Feasible site pair (b :: t).reverse ↔
      site b ∧ (∀ a ∈ t.head?, pair a b) ∧ Feasible site pair t.reverse := by
  unfold Feasible
  simp only [List.isChain_reverse, List.mem_reverse, List.mem_cons, List.isChain_cons']
  constructor
  · rintro ⟨hs, hh, hc⟩
    exact ⟨hs b (Or.inl rfl), hh, fun x hx => hs x (Or.inr hx), hc⟩
  · rintro ⟨hb, hh, hs, hc⟩
    refine ⟨?_, hh, hc⟩
    rintro x (rfl | hx)
    · exact hb
    · exact hs x hx

omit [Fintype α] [DecidablePred site] [DecidableRel pair] in
private lemma cost_reverse_cons (b : α) (t : List α) :
    cost c (b :: t).reverse = c b + cost c t.reverse := by
  simp [cost, List.map_reverse, List.sum_reverse]
  omega

/-- Lower bound: the DP value never exceeds the cost of any feasible configuration of
length `j+1` ending in `b` (written reversed as `b :: t`). -/
theorem dpV_le (j : ℕ) (b : α) (t : List α) (ht : t.length = j)
    (hf : Feasible site pair (b :: t).reverse) :
    dpV site pair c j b ≤ (cost c (b :: t).reverse : ℕ∞) := by
  induction j generalizing b t with
  | zero =>
    obtain rfl : t = [] := List.length_eq_zero_iff.mp ht
    have hb : site b := ((feasible_reverse_cons_iff site pair b []).mp hf).1
    simp [dpV_zero, initV, hb, cost]
  | succ j ih =>
    obtain ⟨a, t', rfl⟩ : ∃ a t', t = a :: t' := by
      cases t with
      | nil => simp at ht
      | cons a t' => exact ⟨a, t', rfl⟩
    obtain ⟨hb, hh, hf'⟩ := (feasible_reverse_cons_iff site pair b (a :: t')).mp hf
    have hab : pair a b := hh a rfl
    have hlen : t'.length = j := by simpa using ht
    have hrec := ih a t' hlen hf'
    rw [dpV_succ, stepV, if_pos hb, cost_reverse_cons, Nat.cast_add]
    have hmem : a ∈ univ.filter (fun a => pair a b) := by simp [hab]
    exact add_le_add_left ((Finset.inf_le hmem).trans hrec) _

/-- Attainment: a finite DP value is the cost of some feasible configuration of
length `j+1` ending in `b`. -/
theorem dpV_attained (j : ℕ) (b : α) (hV : dpV site pair c j b ≠ ⊤) :
    ∃ t : List α, t.length = j ∧ Feasible site pair (b :: t).reverse ∧
      (cost c (b :: t).reverse : ℕ∞) = dpV site pair c j b := by
  induction j generalizing b with
  | zero =>
    rw [dpV_zero, initV] at hV ⊢
    by_cases hb : site b
    · refine ⟨[], rfl, ?_, ?_⟩
      · exact (feasible_reverse_cons_iff site pair b []).mpr ⟨hb, by simp, by simp [Feasible]⟩
      · simp [hb, cost]
    · simp [hb] at hV
  | succ j ih =>
    rw [dpV_succ, stepV] at hV ⊢
    by_cases hb : site b
    · rw [if_pos hb] at hV ⊢
      set s := univ.filter (fun a => pair a b) with hs
      have hinf : s.inf (dpV site pair c j) ≠ ⊤ := by
        intro h; exact hV (by rw [h]; simp)
      have hne : s.Nonempty := by
        rcases s.eq_empty_or_nonempty with h | h
        · exact absurd (by rw [h]; simp) hinf
        · exact h
      obtain ⟨a, ha, heq⟩ := Finset.exists_mem_eq_inf s hne (dpV site pair c j)
      have hab : pair a b := by simpa [hs] using ha
      have hVa : dpV site pair c j a ≠ ⊤ := heq ▸ hinf
      obtain ⟨t', hlen, hf', hcost⟩ := ih a hVa
      refine ⟨a :: t', by simp [hlen], ?_, ?_⟩
      · exact (feasible_reverse_cons_iff site pair b (a :: t')).mpr
          ⟨hb, by simpa using hab, hf'⟩
      · rw [cost_reverse_cons, Nat.cast_add, hcost, heq]
    · simp [hb] at hV

/-- **Main theorem.** The minimum, over feasible configurations of length `N`, of the
additive cost equals the DP optimum `dpMin N` (both `⊤` when nothing is feasible). -/
theorem iInf_feasible_cost_eq_dpMin (N : ℕ) :
    (⨅ (l : List α) (_ : l.length = N) (_ : Feasible site pair l), (cost c l : ℕ∞))
      = dpMin site pair c N := by
  cases N with
  | zero =>
    apply le_antisymm
    · exact iInf_le_of_le [] (iInf_le_of_le rfl (iInf_le_of_le (by simp [Feasible])
        (by simp [cost, dpMin])))
    · refine le_iInf fun l => le_iInf fun hl => le_iInf fun _ => ?_
      simp [dpMin]
  | succ N =>
    apply le_antisymm
    · -- the optimum is attained by a DP witness
      by_cases htop : univ.inf (dpV site pair c N) = ⊤
      · simp [dpMin, htop]
      · have hne : (univ : Finset α).Nonempty := by
          rcases (univ : Finset α).eq_empty_or_nonempty with h | h
          · exact absurd (by rw [h]; simp) htop
          · exact h
        obtain ⟨b, -, heq⟩ := Finset.exists_mem_eq_inf univ hne (dpV site pair c N)
        have hVb : dpV site pair c N b ≠ ⊤ := heq ▸ htop
        obtain ⟨t, hlen, hf, hcost⟩ := dpV_attained site pair c N b hVb
        refine iInf_le_of_le (b :: t).reverse (iInf_le_of_le (by simp [hlen])
          (iInf_le_of_le hf ?_))
        rw [hcost, dpMin, heq]
    · refine le_iInf fun l => le_iInf fun hl => le_iInf fun hf => ?_
      obtain ⟨b, t, hbt⟩ : ∃ b t, l.reverse = b :: t := by
        cases h : l.reverse with
        | nil => simp at h; subst h; simp at hl
        | cons b t => exact ⟨b, t, rfl⟩
      have hl' : l = (b :: t).reverse := by rw [← hbt, List.reverse_reverse]
      subst hl'
      have hlen : t.length = N := by simpa using hl
      calc dpMin site pair c (N + 1) = univ.inf (dpV site pair c N) := rfl
        _ ≤ dpV site pair c N b := Finset.inf_le (mem_univ b)
        _ ≤ _ := dpV_le site pair c N b t hlen hf

/-- Corollary: the problem is infeasible exactly when the DP returns `⊤`. -/
theorem dpMin_eq_top_iff (N : ℕ) :
    dpMin site pair c N = ⊤ ↔ ∀ l : List α, l.length = N → ¬ Feasible site pair l := by
  rw [← iInf_feasible_cost_eq_dpMin]
  simp only [iInf_eq_top, ENat.coe_ne_top, imp_false]

/-- Pair evaluations made by one DP step: for each target `b`, `stepV` filters
all predecessors `a ∈ univ` by `pair a b`. -/
def stepPairEvals (α : Type*) [Fintype α] : ℕ := ∑ _b : α, (univ : Finset α).card

/-- Pair evaluations of the whole pass for chains of length `N + 1` (`N` steps). -/
def dpPairEvals (α : Type*) [Fintype α] (N : ℕ) : ℕ := N * stepPairEvals α

omit [DecidablePred site] [DecidableRel pair] in
theorem stepPairEvals_eq : stepPairEvals α = Fintype.card α ^ 2 := by
  simp [stepPairEvals, sq]

omit [DecidablePred site] [DecidableRel pair] in
/-- The pass costs `N · |α|²` pair evaluations, linear in the chain length. -/
theorem dpPairEvals_eq (N : ℕ) : dpPairEvals α N = N * Fintype.card α ^ 2 := by
  simp [dpPairEvals, stepPairEvals_eq]

omit [DecidablePred site] [DecidableRel pair] in
/-- Brute force enumerates `|α|^N` configurations of length `N`. -/
theorem card_configs (N : ℕ) : Fintype.card (Fin N → α) = Fintype.card α ^ N := by
  simp

end Generic

section TwoStateAutomaton

/-- The bond pair predicate: at least one of two adjacent bonds equals `2`. -/
def bondPair (m m' : ℕ) : Prop := m = 2 ∨ m' = 2

instance : DecidableRel bondPair := fun m m' => by unfold bondPair; infer_instance

/-- Two-state automaton. State `true`: the previous bond was `2` (or no bond yet);
state `false`: the previous bond was not `2`. Reading a non-`2` bond in state
`false` rejects (`none`). -/
def autStep : Bool → ℕ → Option Bool
  | true, m => some (decide (m = 2))
  | false, m => if m = 2 then some true else none

/-- Run the automaton on a word. -/
def autRun : Bool → List ℕ → Option Bool
  | s, [] => some s
  | s, m :: l => (autStep s m).bind (fun s' => autRun s' l)

/-- Acceptance from the initial state. -/
def autAccepts (l : List ℕ) : Prop := (autRun true l).isSome

/-- Invariant of the run: from state `s` the word is accepted iff it satisfies the
pair predicate and, in state `false`, begins with a `2`. -/
theorem autRun_isSome_iff (l : List ℕ) (s : Bool) :
    (autRun s l).isSome ↔
      List.IsChain bondPair l ∧ (s = false → ∀ m ∈ l.head?, m = 2) := by
  induction l generalizing s with
  | nil => cases s <;> simp [autRun]
  | cons m l ih =>
    rw [List.isChain_cons']
    cases s with
    | true =>
      simp only [autRun, autStep, Option.bind_some, ih]
      unfold bondPair
      by_cases hm : m = 2 <;> simp [hm, and_comm]
    | false =>
      by_cases hm : m = 2
      · subst hm
        simp [autRun, autStep, ih, bondPair]
      · simp [autRun, autStep, hm, and_comm]

/-- **The two-state automaton recognises the feasible bond sequences.** -/
theorem autAccepts_iff (l : List ℕ) : autAccepts l ↔ List.IsChain bondPair l := by
  simp [autAccepts, autRun_isSome_iff]

/-- Equivalently: no two adjacent bonds are both different from `2`. -/
theorem isChain_bondPair_iff (l : List ℕ) :
    List.IsChain bondPair l ↔ List.IsChain (fun m m' => ¬ (m ≠ 2 ∧ m' ≠ 2)) l := by
  refine List.IsChain.iff fun m m' => ?_
  unfold bondPair
  tauto

/-- Two bonds from `{1,2,3}` satisfying the pair predicate: exactly five pairs. -/
theorem card_bondPairs_Icc :
    ((Finset.Icc 1 3 ×ˢ Finset.Icc 1 3).filter (fun p : ℕ × ℕ => bondPair p.1 p.2)).card
      = 5 := by
  decide

/-- The non-examples: `(1,1)`, `(1,3)`, `(3,1)`, `(3,3)` are rejected. -/
theorem not_autAccepts_of_ne_two (m m' : ℕ) (hm : m ≠ 2) (hm' : m' ≠ 2) :
    ¬ autAccepts [m, m'] := by
  rw [autAccepts_iff]
  simp [bondPair, hm, hm']

end TwoStateAutomaton

end

end QOU.Confinement.ChainLocalDP
