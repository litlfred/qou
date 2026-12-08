import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# QOU.Molecular.co_lp_dual_binding

**Proposition** ([`prop:co-lp-dual-binding`](../../../quantum-observable-universe/molecular-construction/co-lp-dual-binding.md)),
conditional on each orbital channel binding (`b_i > 0`, the hypothesis the
statement takes from `conj:h2-lp-dual-binding`; the values of `b_i` come from
`conj:q-integer-mass-formula`, and only their signs are used here):

*For `CO` every optimum of the covalent-bond-selection LP fills its budget
`V_CO = 2`, and every integral optimum has an active set of cardinality `2`.
When the transverse channel `π_y` binds no more strongly than `σ` and `π_x`, the
optimum may be taken to be two orthogonal orbital channels `σ ⊥ π_x`.*

## The program (as in the prose proof)

Channels `Fin 3`: `0 = σ` (axial), `1 = π_x`, `2 = π_y` (transverse). Occupations
`x i ∈ [0,1]`, bindings `b i`, budget `V`:

  maximise `b 0 x 0 + b 1 x 1 + b 2 x 2` subject to `x 0 + x 1 + x 2 ≤ V`, `0 ≤ x i ≤ 1`.

The budget is `V_CO = min (cap C) (cap O)` with the octet capacity
`cap Z = min v (8 - v)`, `v = Z - 2`; `cap C = 4`, `cap O = 2`, so `V_CO = 2`
(`coBudget_eq_two`, by `decide`).

## What is proved

* `co_optimum_fills_budget` — with every `b i > 0`, every optimum has
  `x 0 + x 1 + x 2 = 2` (raise an unsaturated channel by
  `ε = min (1 - x j) (2 - Σ x)`).
* `co_lp_value_le_top_two` — the LP dual certificate: with `b 2 ≤ b 0`,
  `b 2 ≤ b 1`, `0 ≤ b 2`, every feasible point has objective `≤ b 0 + b 1`
  (dual `y = b 2` on the budget row, `u = (b 0 - b 2, b 1 - b 2, 0)` on the
  upper bounds). This replaces the total-unimodularity step of the prose proof
  by an explicit optimal vertex.
* `coTopTwo = (1, 1, 0)` (channels `σ`, `π_x` open) is optimal, and its active
  set has cardinality `2`; every integral optimum has an active set of
  cardinality `2`.
* `co_lp_dual_binding` (the `lean.ref` target) conjoins these.

Pairs in which both electrons come from one atom (the dative channel) are
outside the program and are not formalised; `rem:co-dative-third-channel`
discusses them.

## Superseded declarations (kept, not deleted)

The previous version of this file concluded `k* = 3` (the program selecting the
triple bond), which contradicts the statement. Its declarations are kept, under
the names `CoLpDualBindingContext`, `CoGroundStateSelection`,
`co_triple_beats_single`, `co_triple_beats_double` and
`co_triple_bond_selection_conditional`, as a conditional result that is **not**
the statement of `prop:co-lp-dual-binding`.

## Base ring (§7c)

The LP is stated over any linearly ordered commutative ring `R`
(`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`): the proofs use only
order, addition and multiplication; no field operation and nothing archimedean.
-/

namespace QOU.Molecular

/-! ### The budget: octet capacities of C and O -/

/-- Number of valence electrons of a second-row atom of atomic number `Z`
    (outside the `1s²` core). -/
def secondRowValence (Z : ℕ) : ℕ := Z - 2

/-- Octet capacity of a second-row atom: `min v (8 - v)` with `v` its valence
    count (pairs it can form ≤ unpaired electrons and ≤ pairs it lacks). -/
def octetCapacity (Z : ℕ) : ℕ := min (secondRowValence Z) (8 - secondRowValence Z)

/-- The covalent budget of `CO`: `min (cap C) (cap O)`. -/
def coBudget : ℕ := min (octetCapacity 6) (octetCapacity 8)

/-- Carbon (`Z = 6`, `v = 4`) has capacity `4`. -/
theorem octetCapacity_carbon : octetCapacity 6 = 4 := by decide

/-- Oxygen (`Z = 8`, `v = 6`) has capacity `2`. -/
theorem octetCapacity_oxygen : octetCapacity 8 = 2 := by decide

/-- `V_CO = 2`: the binding constraint is oxygen's. -/
theorem coBudget_eq_two : coBudget = 2 := by decide

/-! ### The orthogonal-channel LP -/

section LP

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Feasibility for budget `V`: `0 ≤ x i ≤ 1` and `x 0 + x 1 + x 2 ≤ V`. -/
def CoFeasible (V : R) (x : Fin 3 → R) : Prop :=
  (∀ i, 0 ≤ x i ∧ x i ≤ 1) ∧ x 0 + x 1 + x 2 ≤ V

/-- The LP objective `Σ b i x i`. -/
def coObjective (b x : Fin 3 → R) : R := b 0 * x 0 + b 1 * x 1 + b 2 * x 2

/-- `x` is an optimum of the LP with budget `V` and bindings `b`. -/
def CoOptimal (V : R) (b x : Fin 3 → R) : Prop :=
  CoFeasible V x ∧ ∀ y, CoFeasible V y → coObjective b y ≤ coObjective b x

/-- The vertex with `σ` and `π_x` open, `π_y` closed. -/
def coTopTwo : Fin 3 → R := ![1, 1, 0]

/-- **Every optimum fills the budget.** If every channel binds (`b i > 0`), each
    optimum of the budget-`2` program has `x 0 + x 1 + x 2 = 2`. -/
theorem co_optimum_fills_budget (b x : Fin 3 → R) (hb : ∀ i, 0 < b i)
    (hx : CoOptimal 2 b x) : x 0 + x 1 + x 2 = 2 := by
  obtain ⟨⟨hbox, hsum⟩, hopt⟩ := hx
  by_contra hne
  have hlt : x 0 + x 1 + x 2 < 2 := lt_of_le_of_ne hsum hne
  have h0 := hbox 0; have h1 := hbox 1; have h2 := hbox 2
  -- some channel is unsaturated
  have hj : x 0 < 1 ∨ x 1 < 1 ∨ x 2 < 1 := by
    by_contra h
    push_neg at h
    linarith [h.1, h.2.1, h.2.2]
  rcases hj with hj | hj | hj
  · set ε := min (1 - x 0) (2 - (x 0 + x 1 + x 2)) with hε
    have hεpos : 0 < ε := lt_min (by linarith) (by linarith)
    have hε1 : ε ≤ 1 - x 0 := min_le_left _ _
    have hε2 : ε ≤ 2 - (x 0 + x 1 + x 2) := min_le_right _ _
    have hfeas : CoFeasible (2 : R) ![x 0 + ε, x 1, x 2] := by
      refine ⟨fun i => ?_, ?_⟩
      · fin_cases i <;> simp <;> constructor <;> linarith
      · simp; linarith
    have := hopt _ hfeas
    simp [coObjective] at this
    nlinarith [mul_pos (hb 0) hεpos]
  · set ε := min (1 - x 1) (2 - (x 0 + x 1 + x 2)) with hε
    have hεpos : 0 < ε := lt_min (by linarith) (by linarith)
    have hε1 : ε ≤ 1 - x 1 := min_le_left _ _
    have hε2 : ε ≤ 2 - (x 0 + x 1 + x 2) := min_le_right _ _
    have hfeas : CoFeasible (2 : R) ![x 0, x 1 + ε, x 2] := by
      refine ⟨fun i => ?_, ?_⟩
      · fin_cases i <;> simp <;> constructor <;> linarith
      · simp; linarith
    have := hopt _ hfeas
    simp [coObjective] at this
    nlinarith [mul_pos (hb 1) hεpos]
  · set ε := min (1 - x 2) (2 - (x 0 + x 1 + x 2)) with hε
    have hεpos : 0 < ε := lt_min (by linarith) (by linarith)
    have hε1 : ε ≤ 1 - x 2 := min_le_left _ _
    have hε2 : ε ≤ 2 - (x 0 + x 1 + x 2) := min_le_right _ _
    have hfeas : CoFeasible (2 : R) ![x 0, x 1, x 2 + ε] := by
      refine ⟨fun i => ?_, ?_⟩
      · fin_cases i <;> simp <;> constructor <;> linarith
      · simp; linarith
    have := hopt _ hfeas
    simp [coObjective] at this
    nlinarith [mul_pos (hb 2) hεpos]

/-- **LP dual certificate.** If `π_y` binds no more strongly than `σ` and `π_x`
    (`b 2 ≤ b 0`, `b 2 ≤ b 1`) and `0 ≤ b 2`, every feasible point of the
    budget-`2` program has objective at most `b 0 + b 1`. Dual: `y = b 2` on the
    budget row, `u = (b 0 - b 2, b 1 - b 2, 0)` on the upper bounds. -/
theorem co_lp_value_le_top_two (b x : Fin 3 → R) (h0 : b 2 ≤ b 0) (h1 : b 2 ≤ b 1)
    (hb2 : 0 ≤ b 2) (hx : CoFeasible 2 x) : coObjective b x ≤ b 0 + b 1 := by
  obtain ⟨hbox, hsum⟩ := hx
  have hx0 := hbox 0; have hx1 := hbox 1; have hx2 := hbox 2
  have e0 : (b 0 - b 2) * x 0 ≤ b 0 - b 2 := by
    nlinarith [mul_le_mul_of_nonneg_left hx0.2 (sub_nonneg.mpr h0)]
  have e1 : (b 1 - b 2) * x 1 ≤ b 1 - b 2 := by
    nlinarith [mul_le_mul_of_nonneg_left hx1.2 (sub_nonneg.mpr h1)]
  have e2 : b 2 * (x 0 + x 1 + x 2) ≤ b 2 * 2 := mul_le_mul_of_nonneg_left hsum hb2
  unfold coObjective
  nlinarith [e0, e1, e2]

/-- `coTopTwo` is feasible for budget `2`. -/
theorem coTopTwo_feasible : CoFeasible (2 : R) coTopTwo := by
  refine ⟨fun i => ?_, ?_⟩
  · fin_cases i <;> simp [coTopTwo]
  · simp [coTopTwo]; norm_num

/-- `coTopTwo` (`σ` and `π_x` open) is an optimum of the budget-`2` program. -/
theorem coTopTwo_optimal (b : Fin 3 → R) (h0 : b 2 ≤ b 0) (h1 : b 2 ≤ b 1)
    (hb2 : 0 ≤ b 2) : CoOptimal (2 : R) b coTopTwo := by
  refine ⟨coTopTwo_feasible, fun y hy => ?_⟩
  have := co_lp_value_le_top_two b y h0 h1 hb2 hy
  simpa [coObjective, coTopTwo] using this

/-- For a `0/1` occupation vector, the number of open channels equals
    `x 0 + x 1 + x 2`. -/
theorem co_card_active_eq_sum (x : Fin 3 → R) (hx : ∀ i, x i = 0 ∨ x i = 1) :
    (((Finset.univ.filter fun i => x i = 1).card : ℕ) : R) = x 0 + x 1 + x 2 := by
  have key : ∀ i, (if x i = 1 then (1 : R) else 0) = x i := by
    intro i
    rcases hx i with h | h <;> simp [h]
  rw [Finset.natCast_card_filter, Fin.sum_univ_three, key 0, key 1, key 2]

/-- **The active set has two elements.** Every integral optimum of the
    budget-`2` program with all `b i > 0` opens exactly two channels. -/
theorem co_active_set_card_two (b x : Fin 3 → R) (hb : ∀ i, 0 < b i)
    (hx : CoOptimal 2 b x) (hint : ∀ i, x i = 0 ∨ x i = 1) :
    (Finset.univ.filter fun i => x i = 1).card = 2 := by
  have hfill := co_optimum_fills_budget b x hb hx
  have hc := co_card_active_eq_sum x hint
  rw [hfill] at hc
  exact_mod_cast hc

/-- **Proposition `prop:co-lp-dual-binding`** (resolving declaration).
    With every channel binding (`b i > 0`):
    1. the budget is `V_CO = min (cap C) (cap O) = 2`;
    2. every optimum spends the whole budget;
    3. if moreover `π_y` binds no more strongly than `σ` and `π_x`
       (`b 2 ≤ b 0`, `b 2 ≤ b 1`), the vertex `σ, π_x` open is optimal;
    4. that vertex has an active set of cardinality `2`;
    5. every integral optimum has an active set of cardinality `2`.
    Only part 3 uses the ordering of the bindings. -/
-- Ref: [bertsimas1997] https://www.isbns.net/isbn/9781886529199 (LP duality, integral vertices)
theorem co_lp_dual_binding (b : Fin 3 → R) (hb : ∀ i, 0 < b i) :
    coBudget = 2 ∧
    (∀ x, CoOptimal ((coBudget : ℕ) : R) b x → x 0 + x 1 + x 2 = 2) ∧
    (b 2 ≤ b 0 → b 2 ≤ b 1 → CoOptimal ((coBudget : ℕ) : R) b coTopTwo) ∧
    (Finset.univ.filter fun i => (coTopTwo : Fin 3 → R) i = 1).card = 2 ∧
    (∀ x, CoOptimal ((coBudget : ℕ) : R) b x → (∀ i, x i = 0 ∨ x i = 1) →
      (Finset.univ.filter fun i => x i = 1).card = 2) := by
  have hV : ((coBudget : ℕ) : R) = 2 := by rw [coBudget_eq_two]; norm_num
  have hint : ∀ i, (coTopTwo : Fin 3 → R) i = 0 ∨ (coTopTwo : Fin 3 → R) i = 1 := by
    intro i; fin_cases i <;> simp [coTopTwo]
  refine ⟨coBudget_eq_two, ?_, ?_, ?_, ?_⟩
  · intro x hx; rw [hV] at hx; exact co_optimum_fills_budget b x hb hx
  · intro h0 h1; rw [hV]; exact coTopTwo_optimal b h0 h1 (le_of_lt (hb 2))
  · have hc := co_card_active_eq_sum (coTopTwo : Fin 3 → R) hint
    have : (coTopTwo : Fin 3 → R) 0 + coTopTwo 1 + coTopTwo 2 = 2 := by
      simp [coTopTwo]; norm_num
    rw [this] at hc
    exact_mod_cast hc
  · intro x hx hxint; rw [hV] at hx; exact co_active_set_card_two b x hb hx hxint

end LP

/-! ### Superseded: the conditional triple-bond selection (NOT the statement)

Kept so that no declaration disappears. These conclude `k* = 3` from a
hypothesis that bond order `3` minimises `Φ₁`; the proposition now states that
the covalent program selects an active set of size `2`, with the third bond
dative. Nothing in the library uses them. -/

section Superseded

variable {R : Type*} [Preorder R]

/-- Data of the superseded triple-bond-selection claim. -/
class CoLpDualBindingContext (R : Type*) [Preorder R] where
  /-- The selected CO bond order `k* ∈ {1, 2, 3}` (definitional input). -/
  k_star : ℕ
  /-- The triple bond is selected: `k* = 3` (definitional input). -/
  k_star_def : k_star = 3
  /-- `Φ₁` at bond order `k`. -/
  Phi_1_k : ℕ → R

/-- §3b-cond hypothesis class of the superseded claim: bond order `3`
    minimises `Φ₁` over the candidate orders `{1, 2, 3}`. -/
class CoGroundStateSelection (ctx : CoLpDualBindingContext R) : Prop where
  /-- Bond order 3 minimises `Φ₁` over the candidate orders. -/
  triple_minimises : ∀ k : ℕ, k ≤ 3 → ctx.Phi_1_k 3 ≤ ctx.Phi_1_k k

/-- Superseded: `Φ₁(3) ≤ Φ₁(1)` under `CoGroundStateSelection`. -/
theorem co_triple_beats_single (ctx : CoLpDualBindingContext R)
    [hc : CoGroundStateSelection ctx] :
    ctx.Phi_1_k 3 ≤ ctx.Phi_1_k 1 :=
  hc.triple_minimises 1 (by omega)

/-- Superseded: `Φ₁(3) ≤ Φ₁(2)` under `CoGroundStateSelection`. -/
theorem co_triple_beats_double (ctx : CoLpDualBindingContext R)
    [hc : CoGroundStateSelection ctx] :
    ctx.Phi_1_k 3 ≤ ctx.Phi_1_k 2 :=
  hc.triple_minimises 2 (by omega)

/-- Superseded (formerly named `co_lp_dual_binding`): the conditional
    triple-bond selection `k* = 3`. Not the statement of
    `prop:co-lp-dual-binding`, which selects a covalent active set of size `2`. -/
theorem co_triple_bond_selection_conditional (ctx : CoLpDualBindingContext R)
    [hc : CoGroundStateSelection ctx] :
    ctx.k_star = 3 ∧
    ctx.Phi_1_k 3 ≤ ctx.Phi_1_k 1 ∧
    ctx.Phi_1_k 3 ≤ ctx.Phi_1_k 2 :=
  ⟨ctx.k_star_def, co_triple_beats_single ctx, co_triple_beats_double ctx⟩

end Superseded

end QOU.Molecular
