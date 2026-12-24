import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Set.Finite.Basic
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic

/-!
# The edge weight `q^{±1}` of a Tait graph, from the crossing split

Issue #12021, bean `qou-fl77`. The audit
`docs/audits/2026-12-05-tait-edge-weight-derivation.md` derives this on paper;
here it is proved, over any commutative ring.

**Setting.** A finite multigraph with vertices `V`, edges `E`, end points
`src, tgt` and a sign `s e` on each edge. At each crossing the Kauffman split has
two terms, with coefficients `A^s` and `A^{-s}`. The first joins the two shaded
regions (the edge is kept), the second separates them (the edge is dropped). So a
state is a set `S` of kept edges. By Euler's formula it consists of
`2 k(S) + |S| - |V|` loops, where `k(S)` is the number of components of `(V, S)`.
This count is the definition `loops` here; `QOU.Core.TaitEdgeWeightTests` checks
it on two planar diagrams, against loops traced on the diagram itself.

**Results.**
* `stateWeight_eq`: the coefficient of a state is `A^{-Σ s}` times the product of
  `q^{s e}` over the kept edges, with `q = A²`. So a Tait edge of sign `s` has
  weight `q^s`.
* `bracket_eq_potts`: for every loop value `d`, `d^{|V|}` times the bracket sum is
  `A^{-Σ s} Σ_S d^{2 k(S)} ∏_{e ∈ S} d q^{s e}`. This is the random-cluster sum
  with edge weight `v_e = d q^{s e}` and `Q = d²`.
* `card_le_comp_add_card`: `|V| ≤ k(S) + |S|`, so a state has at least `k(S)`
  loops.
* `loops_eq_one_iff`: a state is one loop exactly when it is a spanning tree.
* `bracket_zero`: at loop value `d = 0` the normalised bracket is `A^{-Σ s}`
  times the spanning-tree sum with edge weights `q^{s e}`.

At `d = -(A² + A^{-2})` the value `d = 0` means `q² = -1`. Only there is the
bracket a spanning-tree sum, that is, a network determinant.
-/

set_option autoImplicit false

namespace QOU.TaitWeight

open Finset

variable {V E : Type*} [Fintype V] [Fintype E] [DecidableEq E]

/-! ## Components -/

/-- Two vertices are joined by a kept edge. -/
def Joined (src tgt : E → V) (S : Finset E) (u v : V) : Prop :=
  ∃ e ∈ S, src e = u ∧ tgt e = v

/-- The number of components of the graph with edge set `S`. -/
noncomputable def comp (src tgt : E → V) (S : Finset E) : ℕ :=
  Nat.card (Quot (Joined src tgt S))

omit [Fintype E] [DecidableEq E] in
/-- With no edges, every vertex is a component. -/
theorem comp_empty (src tgt : E → V) : comp src tgt ∅ = Fintype.card V := by
  rw [comp, ← Nat.card_eq_fintype_card]
  refine (Nat.card_congr (Equiv.ofBijective (Quot.mk _) ⟨fun u v h => ?_, Quot.mk_surjective⟩)).symm
  have : ∀ a b : V, Joined src tgt ∅ a b → a = b := by
    rintro a b ⟨e, he, -⟩
    simp at he
  exact congrArg (Quot.lift id this) h

omit [Fintype E] in
/-- Adding one edge joins at most two components. -/
theorem comp_le_insert (src tgt : E → V) (S : Finset E) (e : E) :
    comp src tgt S ≤ comp src tgt (insert e S) + 1 := by
  let mk : V → Quot (Joined src tgt S) := Quot.mk _
  have hex : ∀ a, ∃ y, (mk a = mk (tgt e) ∧ y = mk (src e)) ∨ (mk a ≠ mk (tgt e) ∧ y = mk a) :=
    fun a => by
      by_cases h : mk a = mk (tgt e)
      · exact ⟨_, .inl ⟨h, rfl⟩⟩
      · exact ⟨_, .inr ⟨h, rfl⟩⟩
  choose f hf using hex
  have hg : ∀ a b, Joined src tgt (insert e S) a b → f a = f b := by
    rintro a b ⟨c, hc, rfl, rfl⟩
    rcases mem_insert.1 hc with rfl | hc
    · rcases hf (src c) with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
      rcases hf (tgt c) with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · rw [h2, h4]
      · exact absurd rfl h3
      · rw [h2, h4]
      · exact absurd rfl h3
    · have h0 : mk (src c) = mk (tgt c) := Quot.sound ⟨c, hc, rfl, rfl⟩
      rcases hf (src c) with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
      rcases hf (tgt c) with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · rw [h2, h4]
      · exact absurd (h0.symm.trans h1) h3
      · exact absurd (h0.trans h3) h1
      · rw [h2, h4, h0]
  let g : Option (Quot (Joined src tgt (insert e S))) → Quot (Joined src tgt S) :=
    fun o => o.elim (mk (tgt e)) (Quot.lift f hg)
  have hs : Function.Surjective g := by
    intro x
    obtain ⟨v, rfl⟩ := Quot.mk_surjective x
    rcases hf v with ⟨h, -⟩ | ⟨-, h⟩
    · exact ⟨none, h.symm⟩
    · exact ⟨some (Quot.mk _ v), h⟩
  have := Nat.card_le_card_of_surjective g hs
  rwa [Finite.card_option] at this

omit [Fintype E] in
/-- A graph with `k` components has at least `|V| - k` edges. -/
theorem card_le_comp_add_card (src tgt : E → V) (S : Finset E) :
    Fintype.card V ≤ comp src tgt S + S.card := by
  induction S using Finset.induction_on with
  | empty => simp [comp_empty]
  | insert e S he ih =>
    have := comp_le_insert src tgt S e
    rw [card_insert_of_notMem he]
    omega

omit [Fintype E] [DecidableEq E] in
/-- A nonempty graph has a component. -/
theorem comp_pos [Nonempty V] (src tgt : E → V) (S : Finset E) : 0 < comp src tgt S := by
  have : Nonempty (Quot (Joined src tgt S)) := ‹Nonempty V›.map (Quot.mk _)
  exact Nat.card_pos

/-! ## Loops of a state -/

/-- The number of loops of the state that keeps the edges `S`. -/
noncomputable def loops (src tgt : E → V) (S : Finset E) : ℕ :=
  2 * comp src tgt S + S.card - Fintype.card V

/-- `S` is a spanning tree: connected, with one edge fewer than vertices. -/
def IsSpanningTree (src tgt : E → V) (S : Finset E) : Prop :=
  comp src tgt S = 1 ∧ S.card + 1 = Fintype.card V

omit [Fintype E] in
/-- The defining subtraction never truncates. -/
theorem loops_add_card (src tgt : E → V) (S : Finset E) :
    loops src tgt S + Fintype.card V = 2 * comp src tgt S + S.card := by
  have := card_le_comp_add_card src tgt S
  unfold loops
  omega

omit [Fintype E] in
/-- **One-loop states are spanning trees.** -/
theorem loops_eq_one_iff [Nonempty V] (src tgt : E → V) (S : Finset E) :
    loops src tgt S = 1 ↔ IsSpanningTree src tgt S := by
  have h1 := card_le_comp_add_card src tgt S
  have h2 := loops_add_card src tgt S
  have h3 := comp_pos src tgt S
  unfold IsSpanningTree
  omega

omit [Fintype E] in
/-- Every state has a loop. -/
theorem loops_pos [Nonempty V] (src tgt : E → V) (S : Finset E) : 0 < loops src tgt S := by
  have h1 := card_le_comp_add_card src tgt S
  have h2 := loops_add_card src tgt S
  have h3 := comp_pos src tgt S
  omega

/-! ## The weights -/

variable {R : Type*} [CommRing R]

/-- The coefficient of a state: `A^s` for a kept edge, `A^{-s}` for a dropped one. -/
def stateWeight (A : Rˣ) (s : E → ℤ) (S : Finset E) : Rˣ :=
  (∏ e ∈ S, A ^ s e) * ∏ e ∈ Sᶜ, A ^ (-s e)

/-- **A Tait edge of sign `s` has weight `q^s`, `q = A²`**, up to one overall factor. -/
theorem stateWeight_eq (A : Rˣ) (s : E → ℤ) (S : Finset E) :
    stateWeight A s S = A ^ (-∑ e, s e) * ∏ e ∈ S, (A ^ 2) ^ s e := by
  have key : ∀ T : Finset E, ∏ e ∈ T, A ^ s e = A ^ ∑ e ∈ T, s e := fun T => by
    induction T using Finset.induction_on with
    | empty => simp
    | insert e T he ih => rw [prod_insert he, sum_insert he, ih, zpow_add]
  have h2 : ∀ e, (A ^ 2) ^ s e = A ^ s e * A ^ s e := fun e => by
    rw [← zpow_natCast, ← zpow_mul, ← zpow_add]
    congr 1
    push_cast
    ring
  have hsum := sum_add_sum_compl S s
  rw [stateWeight, prod_congr rfl (fun e _ => h2 e), prod_mul_distrib, key,
    prod_congr rfl (fun e _ => zpow_neg A (s e)), prod_inv_distrib, key, ← hsum,
    ← zpow_neg, ← zpow_add, ← zpow_add, ← zpow_add]
  congr 1
  ring

/-- The Kauffman state sum, normalised so that one loop has value `1`. -/
noncomputable def bracket (src tgt : E → V) (A : Rˣ) (s : E → ℤ) (d : R) : R :=
  ∑ S : Finset E, (stateWeight A s S : R) * d ^ (loops src tgt S - 1)

/-- **The bracket is a random-cluster sum**, with edge weight `d q^s` and `Q = d²`. The
factor `d` on the left restores the loop removed by the normalisation. -/
theorem bracket_eq_potts [Nonempty V] (src tgt : E → V) (A : Rˣ) (s : E → ℤ) (d : R) :
    d ^ Fintype.card V * (d * bracket src tgt A s d)
      = (A ^ (-∑ e, s e) : Rˣ) *
        ∑ S : Finset E, (d ^ 2) ^ comp src tgt S * ∏ e ∈ S, d * ((A ^ 2) ^ s e : Rˣ) := by
  rw [bracket, mul_sum, mul_sum, mul_sum]
  refine sum_congr rfl fun S _ => ?_
  have h1 : d ^ loops src tgt S = d * d ^ (loops src tgt S - 1) := by
    rw [← pow_succ', Nat.sub_add_cancel (loops_pos src tgt S)]
  have h2 : d ^ Fintype.card V * d ^ loops src tgt S = (d ^ 2) ^ comp src tgt S * d ^ S.card := by
    rw [← pow_mul, ← pow_add, ← pow_add, ← loops_add_card src tgt S, add_comm]
  rw [prod_mul_distrib, prod_const, stateWeight_eq, Units.val_mul, Units.coe_prod]
  rw [h1] at h2
  linear_combination ((A ^ (-∑ e, s e) : Rˣ) : R) * (∏ e ∈ S, (((A ^ 2) ^ s e : Rˣ) : R)) * h2

/-- **At loop value zero the bracket is the weighted spanning-tree sum**, each edge of
sign `s` having weight `q^s`. -/
theorem bracket_zero [Nonempty V] (src tgt : E → V) (A : Rˣ) (s : E → ℤ)
    [DecidablePred (IsSpanningTree src tgt)] :
    bracket src tgt A s (0 : R)
      = (A ^ (-∑ e, s e) : Rˣ) *
        ∑ S : Finset E with IsSpanningTree src tgt S, ∏ e ∈ S, (((A ^ 2) ^ s e : Rˣ) : R) := by
  rw [bracket, mul_sum, sum_filter]
  refine sum_congr rfl fun S _ => ?_
  have hp := loops_pos src tgt S
  by_cases h : IsSpanningTree src tgt S
  · rw [if_pos h, (loops_eq_one_iff src tgt S).2 h, stateWeight_eq, Units.val_mul, Units.coe_prod]
    simp
  · have : loops src tgt S - 1 ≠ 0 := fun h0 =>
      h ((loops_eq_one_iff src tgt S).1 (by omega))
    rw [if_neg h, zero_pow this, mul_zero]

end QOU.TaitWeight
