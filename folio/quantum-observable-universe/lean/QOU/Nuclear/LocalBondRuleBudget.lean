import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# The min rule is the largest local bond rule that keeps a per-node budget

Work item `qou-bpn1`. Mathematics behind `conj:per-nucleon-port-budget`.

A local rule `w` gives the bond between a node of degree `d` and a node of degree `d'` the weight
`w d d'`. It keeps the budget `β` when, on every finite graph, the weights of the bonds at each node
add up to at most `β`. Over an ordered commutative ring:

* `keepsBudget_iff`: `w` keeps the budget `β ≥ 0` on every finite graph exactly when `d·w d d' ≤ β`
  for all `d, d' ≥ 1`. One direction uses the complete bipartite graph, in which every node of
  degree `d` has only neighbours of degree `d'`.
* `minRule_keepsBudget`, `le_minRule`: let `c d` satisfy `d·c d = β` (so `c d = β/d`). The rule
  `min(1, c d, c d')` is symmetric, is at most `1`, keeps the budget, and every symmetric rule with
  those properties is at most it at all degrees `≥ 1`.

With `β = 3` this is the rule of the conjecture. What is not proved: that nuclear bonds follow the
largest local rule. The statement is about rules that see only the two degrees; a rule that looks at
more of the graph can give a bond more. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.LocalBondRuleBudget

open Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The local rule `w` keeps the budget `β` at every node of every finite graph. -/
def KeepsBudget (w : ℕ → ℕ → K) (β : K) : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (v : V),
    ∑ u ∈ G.neighborFinset v, w (G.degree v) (G.degree u) ≤ β

instance decidableBip (m n : ℕ) : DecidableRel (completeBipartiteGraph (Fin m) (Fin n)).Adj :=
  fun a b => by unfold completeBipartiteGraph; infer_instance

theorem neighborFinset_inl (m n : ℕ) (i : Fin m) :
    (completeBipartiteGraph (Fin m) (Fin n)).neighborFinset (Sum.inl i) =
      univ.map Function.Embedding.inr := by
  ext x; cases x <;> rw [SimpleGraph.mem_neighborFinset] <;> simp [completeBipartiteGraph]

theorem neighborFinset_inr (m n : ℕ) (j : Fin n) :
    (completeBipartiteGraph (Fin m) (Fin n)).neighborFinset (Sum.inr j) =
      univ.map Function.Embedding.inl := by
  ext x; cases x <;> rw [SimpleGraph.mem_neighborFinset] <;> simp [completeBipartiteGraph]

theorem degree_inl (m n : ℕ) (i : Fin m) :
    (completeBipartiteGraph (Fin m) (Fin n)).degree (Sum.inl i) = n := by
  rw [← SimpleGraph.card_neighborFinset_eq_degree, neighborFinset_inl, card_map, card_univ,
    Fintype.card_fin]

theorem degree_inr (m n : ℕ) (j : Fin n) :
    (completeBipartiteGraph (Fin m) (Fin n)).degree (Sum.inr j) = m := by
  rw [← SimpleGraph.card_neighborFinset_eq_degree, neighborFinset_inr, card_map, card_univ,
    Fintype.card_fin]

/-- **A local rule keeps the budget on every finite graph iff `d·w d d' ≤ β`.** -/
theorem keepsBudget_iff {w : ℕ → ℕ → K} {β : K} (hβ : 0 ≤ β) :
    KeepsBudget w β ↔ ∀ d d' : ℕ, 1 ≤ d → 1 ≤ d' → (d : K) * w d d' ≤ β := by
  constructor
  · intro h d d' hd hd'
    have e := h (Fin d' ⊕ Fin d) (completeBipartiteGraph (Fin d') (Fin d)) (Sum.inl ⟨0, hd'⟩)
    rw [degree_inl, neighborFinset_inl, sum_map] at e
    have hc : ∀ x ∈ (univ : Finset (Fin d)), w d ((completeBipartiteGraph (Fin d') (Fin d)).degree
        ((Function.Embedding.inr : Fin d ↪ Fin d' ⊕ Fin d) x)) = w d d' :=
      fun x _ => congrArg (w d) (degree_inr d' d x)
    rw [sum_congr rfl hc, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] at e
    exact e
  · intro h V _ _ G _ v
    rcases Nat.eq_zero_or_pos (G.degree v) with h0 | hpos
    · rw [← SimpleGraph.card_neighborFinset_eq_degree, card_eq_zero] at h0
      rw [h0, sum_empty]; exact hβ
    · have hd : (0 : K) < (G.degree v : K) := by exact_mod_cast hpos
      have hterm : ∀ u ∈ G.neighborFinset v,
          (G.degree v : K) * w (G.degree v) (G.degree u) ≤ β := by
        intro u hu
        refine h _ _ hpos ?_
        rw [SimpleGraph.mem_neighborFinset] at hu
        exact (G.degree_pos_iff_exists_adj u).mpr ⟨v, hu.symm⟩
      have hs := sum_le_sum hterm
      rw [← mul_sum, sum_const, nsmul_eq_mul, SimpleGraph.card_neighborFinset_eq_degree] at hs
      exact le_of_mul_le_mul_left hs hd

/-- The min rule with node shares `c`. -/
def minRule (c : ℕ → K) (d d' : ℕ) : K := min 1 (min (c d) (c d'))

omit [IsStrictOrderedRing K] in
theorem minRule_symm (c : ℕ → K) (d d' : ℕ) : minRule c d d' = minRule c d' d := by
  unfold minRule; rw [min_comm (c d)]

omit [IsStrictOrderedRing K] in
theorem minRule_le_one (c : ℕ → K) (d d' : ℕ) : minRule c d d' ≤ 1 := min_le_left _ _

/-- The min rule keeps the budget on every finite graph. -/
theorem minRule_keepsBudget {c : ℕ → K} {β : K} (hβ : 0 ≤ β)
    (hc : ∀ d : ℕ, 1 ≤ d → (d : K) * c d = β) : KeepsBudget (minRule c) β := by
  rw [keepsBudget_iff hβ]
  intro d d' hd _
  rw [← hc d hd]
  exact mul_le_mul_of_nonneg_left ((min_le_right _ _).trans (min_le_left _ _)) (Nat.cast_nonneg d)

/-- **The min rule is the largest.** A symmetric local rule with weights at most `1` that keeps the
budget on every finite graph is at most the min rule, at all degrees `≥ 1`. -/
theorem le_minRule {c : ℕ → K} {β : K} (hβ : 0 ≤ β) (hc : ∀ d : ℕ, 1 ≤ d → (d : K) * c d = β)
    {w : ℕ → ℕ → K} (hsymm : ∀ d d', w d d' = w d' d) (h1 : ∀ d d', w d d' ≤ 1)
    (hw : KeepsBudget w β) {d d' : ℕ} (hd : 1 ≤ d) (hd' : 1 ≤ d') : w d d' ≤ minRule c d d' := by
  rw [keepsBudget_iff hβ] at hw
  have key : ∀ e e' : ℕ, 1 ≤ e → 1 ≤ e' → w e e' ≤ c e := by
    intro e e' he he'
    have hpos : (0 : K) < (e : K) := by exact_mod_cast he
    exact le_of_mul_le_mul_left ((hw e e' he he').trans_eq (hc e he).symm) hpos
  exact le_min (h1 d d') (le_min (key d d' hd hd') (hsymm d d' ▸ key d' d hd' hd))

/-- **The min rule is the greatest element** of the symmetric local rules with weights at most `1` that
keep the budget, compared at all degrees `≥ 1`; and keeping the budget is the condition `d·w d d' ≤ β`. -/
theorem minRule_isGreatest {c : ℕ → K} {β : K} (hβ : 0 ≤ β)
    (hc : ∀ d : ℕ, 1 ≤ d → (d : K) * c d = β) :
    (∀ w : ℕ → ℕ → K,
      KeepsBudget w β ↔ ∀ d d' : ℕ, 1 ≤ d → 1 ≤ d' → (d : K) * w d d' ≤ β) ∧
    ((∀ d d', minRule c d d' = minRule c d' d) ∧ (∀ d d', minRule c d d' ≤ 1) ∧
      KeepsBudget (minRule c) β) ∧
    ∀ w : ℕ → ℕ → K, (∀ d d', w d d' = w d' d) → (∀ d d', w d d' ≤ 1) → KeepsBudget w β →
      ∀ d d' : ℕ, 1 ≤ d → 1 ≤ d' → w d d' ≤ minRule c d d' :=
  ⟨fun _ => keepsBudget_iff hβ,
    ⟨minRule_symm c, minRule_le_one c, minRule_keepsBudget hβ hc⟩,
    fun _ hs h1 hw _ _ hd hd' => le_minRule hβ hc hs h1 hw hd hd'⟩

end QOU.Nuclear.LocalBondRuleBudget
