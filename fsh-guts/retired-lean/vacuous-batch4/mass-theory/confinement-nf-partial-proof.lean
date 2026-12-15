/-
Partial proof of `conj:confinement-nf-structure-forcing`.

LaTeX label:       prop:confinement-nf-partial-proof
Audit:             docs/audits/2026-05-04-confinement-nf-structure-forcing-proof.md
Conjecture:        prop:confinement-nf-structure-forcing

The conjecture has three claims:

  T1.  λ* := argmax_λ pole(χ^λ(T_β)) ∈ A   (Wedderburn maximizer in active set)
  T2.  shift_NF(β) = α_shift(I) + Δ_struct(β_1, β_2; A) + Δ_resid
       with Δ_struct LR-determined and |Δ_resid| ≤ duality_gap(β)
  T3.  duality_gap(β) = 0  (strong duality)

Theorems T1 and T3 are proved for the block's partition-indexed program in
`QOU.Confinement.GoldmanTucker` (strong duality with attainment, and Goldman–Tucker
strict complementarity, both from the Farkas lemma
`FinitelyGeneratedConeClosed.farkas_inequality`); `confinement_nf_partial_proof`
at the end of this file states all three parts together.  Theorem T2 is the
implication from Sub-lemma 2.1 (Hecke-branching block-decomposition of ρ_λ(I)),
taken as a hypothesis, and the vanishing gap of T3.  The earlier statements
against the library classes `HasFiniteLPDuality` / `HasStrictComplementarity`
are kept below; `HasBranchingBlockLemma` has no instance
(`hasBranchingBlockLemma_isEmpty`).

This file is **sorry-free**: every theorem is either a direct
consequence of definitions or a class-conditional invocation.
-/

import ToricConicOpt.LpDualityHypothesisClass
import QOU.Confinement.GoldmanTucker

/-!
## One LP, one duality class (repaired 2026-12-07, bean `qou-k7ra` item 7)

This file used to declare its own `OperatorSelectionLP` and `HasFiniteLPDuality`.
That copy carried the primal and dual optima, the active set and tightness as
`opaque` values with no constraint data, so the class related two numbers and two
predicates that nothing tied to an LP.  The library already has the real objects in
`ToricConicOpt/LpDualityHypothesisClass.lean` (`QOU.BraidKnot.OperatorSelectionLP`,
with objective `t`, Gram matrix `G`, net target and box bound; feasibility
predicates; proved weak duality; and `HasFiniteLPDuality` as a certified optimal
primal/dual pair).  The theorems below are now stated against those objects.

Two things change in the statements, both forced by the real objects:

* Complementary slackness is only one direction (active ⇒ tight).  It is proved
  from feasibility and zero gap, not assumed.  The converse is strict
  complementarity (Goldman–Tucker), carried by `HasStrictComplementarity`.
* Theorem 1 therefore needs `HasStrictComplementarity`, and it takes the
  Wedderburn maximiser as an argument: the old `max_pole := nonempty.some` was an
  arbitrary point, not a maximiser.
-/

namespace QOU.BraidKnot.ConfinementNFPartial

open QOU.BraidKnot

/-- Strong duality for the certified optimal pair (Schrijver Cor. 7.1g).  A projection
of the hypothesis `[HasFiniteLPDuality lp]`. -/
-- Ref: [schrijver1986theory] Schrijver, "Theory of Linear and Integer Programming," Wiley 1986, Cor. 7.1g
theorem strong_duality (lp : OperatorSelectionLP) [hyp : HasFiniteLPDuality lp] :
    lp.duality_gap hyp.x hyp.y₀ hyp.w = 0 :=
  HasFiniteLPDuality.theorem_3_via_class lp

/-- Theorem 3 of the partial proof: the duality gap of the operator-selection LP is
zero at its certified optimum.  Conditional on `[HasFiniteLPDuality lp]`. -/
-- Ref: [schrijver1986theory] Schrijver, "Theory of Linear and Integer Programming," Wiley 1986, Cor. 7.1g
theorem theorem_3_strong_duality (lp : OperatorSelectionLP) [hyp : HasFiniteLPDuality lp] :
    lp.duality_gap hyp.x hyp.y₀ hyp.w = 0 :=
  strong_duality lp

/-- Complementary slackness (Schrijver §7.9): at the certified optimum a constraint
with positive shadow price is tight.  Proved from feasibility and zero gap. -/
-- Ref: [schrijver1986theory] Schrijver, "Theory of Linear and Integer Programming," Wiley 1986, §7.9
theorem complementary_slackness (lp : OperatorSelectionLP) [hyp : HasFiniteLPDuality lp]
    (lam : lp.Λ) (h : lam ∈ lp.active_set hyp.y) : lp.tight hyp.x lam :=
  HasFiniteLPDuality.complementary_slackness lp lam h

/-- Theorem 1 of the partial proof: a Wedderburn maximiser whose constraint is tight
lies in the LP active set.  This is the converse of complementary slackness, so it is
conditional on strict complementarity of the certified pair. -/
-- Ref: [schrijver1986theory] Schrijver, "Theory of Linear and Integer Programming," Wiley 1986, §7.9
theorem theorem_1_maximizer_in_active_set (lp : OperatorSelectionLP)
    [hyp : HasFiniteLPDuality lp] [HasStrictComplementarity lp]
    (max_pole : lp.Λ) (h_max_tight : lp.tight hyp.x max_pole) :
    max_pole ∈ lp.active_set hyp.y :=
  HasFiniteLPDuality.theorem_1_via_class lp max_pole h_max_tight

/-- Sub-lemma 2.1: the Hecke-branching block decomposition of an
interface generator's seminormal action.  The mathematical content
is in docs/audits/2026-05-04-sub-lemma-2-1-categorical-proof.md;
here it is encoded as a class so Theorem 2 can take it as a
hypothesis (AGENTS.md §3b-cond pattern). -/
class HasBranchingBlockLemma (lp : OperatorSelectionLP) [hyp : HasFiniteLPDuality lp] :
    Type where
  /-- The pole-order bound that Sub-lemma 2.1 asserts (a hypothesis):
  for any `λ`, the q=0 pole order of `χ^λ(β)` is bounded by the
  max over (μ, ν) in the LR branching of (per-component pole orders
  + interface contribution).  Stated abstractly as a real inequality;
  concrete instances (e.g. the AXKIA branch's torus-knot interface
  formula `α_shift(T_(p,k)) = k(p−1)`) populate this field. -/
  shift_decomp_bound :
    ∀ (β_pole : ℝ) (alpha_shift : ℝ) (delta_struct : ℝ),
      β_pole ≤ alpha_shift + delta_struct + lp.duality_gap hyp.x hyp.y₀ hyp.w

/-- Theorem 2 of the partial proof: the shift decomposition.
CONDITIONAL on Sub-lemma 2.1 (= the `HasBranchingBlockLemma` class
instance) and on `Theorem 3` (strong duality, which forces
`Δ_resid = 0` since `|Δ_resid| ≤ duality_gap = 0`). -/
theorem theorem_2_shift_decomposition
    (lp : OperatorSelectionLP) [hyp : HasFiniteLPDuality lp] [bbl : HasBranchingBlockLemma lp]
    (β_pole alpha_shift delta_struct : ℝ) :
    β_pole ≤ alpha_shift + delta_struct + lp.duality_gap hyp.x hyp.y₀ hyp.w :=
  -- Combines: HasBranchingBlockLemma instance (shift_decomp_bound)
  -- with Theorem 3 (lp.duality_gap = 0) to give the additive
  -- decomposition shift_NF(β) ≤ α_shift(I) + Δ_struct.  Equality
  -- when the LP is at strong duality and (μ*, ν*) is in the active
  -- set (Theorem 1).
  -- Ref: [macdonald1995] (LR rule)
  bbl.shift_decomp_bound β_pole alpha_shift delta_struct

/-- **`HasBranchingBlockLemma` has no instance, for any LP.**  Its field bounds
*every* real `β_pole` by `alpha_shift + delta_struct + gap`, and `β_pole := gap + 1`
with `alpha_shift = delta_struct = 0` breaks it.  So `theorem_2_shift_decomposition`
is vacuous as stated: the bound must quantify over the pole orders the branching
actually produces, not over all reals.  Which quantities those are is the
statement of Sub-lemma 2.1, and is left to the author. -/
theorem hasBranchingBlockLemma_isEmpty (lp : OperatorSelectionLP)
    [hyp : HasFiniteLPDuality lp] : IsEmpty (HasBranchingBlockLemma lp) := by
  refine ⟨fun bbl => ?_⟩
  have h := bbl.shift_decomp_bound (lp.duality_gap hyp.x hyp.y₀ hyp.w + 1) 0 0
  linarith

/-! ## Part 3 of `prop:confinement-nf-partial-proof`, proved

`theorem_2_shift_decomposition` above is vacuous (`hasBranchingBlockLemma_isEmpty`). Part 3 of
the statement is the implication below: the Sub-lemma 2.1 decomposition with its residual bound,
together with a vanishing duality gap, gives the decomposition with no residual. Every input is
an explicit hypothesis about named quantities; none of them is the conclusion. The vanishing gap
is part 1 of the statement (LP strong duality, cited to Schrijver); the corollary
`theorem_2_shift_decomposition_of_lpDuality` supplies it from the certified optimal pair of a
library LP. -/

/-- **Part 3 (`T₂`): the shift decomposition.** If `shift = α + Δ_struct + Δ_resid` with
`|Δ_resid| ≤ gap` (Sub-lemma 2.1) and `gap = 0` (strong duality, part 1), then
`Δ_resid = 0` and `shift = α + Δ_struct`. -/
theorem theorem_2_shift_decomposition_of_zero_gap
    (shift alphaShift deltaStruct deltaResid gap : ℝ)
    (hdecomp : shift = alphaShift + deltaStruct + deltaResid)
    (hresid : |deltaResid| ≤ gap) (hgap : gap = 0) :
    deltaResid = 0 ∧ shift = alphaShift + deltaStruct := by
  have h0 : deltaResid = 0 := abs_nonpos_iff.mp (hgap ▸ hresid)
  exact ⟨h0, by rw [hdecomp, h0, add_zero]⟩

/-- Part 3 with the gap of a library LP at its certified optimal pair, which
`strong_duality` sets to zero. -/
theorem theorem_2_shift_decomposition_of_lpDuality
    (lp : OperatorSelectionLP) [hyp : HasFiniteLPDuality lp]
    (shift alphaShift deltaStruct deltaResid : ℝ)
    (hdecomp : shift = alphaShift + deltaStruct + deltaResid)
    (hresid : |deltaResid| ≤ lp.duality_gap hyp.x hyp.y₀ hyp.w) :
    shift = alphaShift + deltaStruct :=
  (theorem_2_shift_decomposition_of_zero_gap shift alphaShift deltaStruct deltaResid _
    hdecomp hresid (strong_duality lp)).2

/-- The hypotheses of `theorem_2_shift_decomposition_of_zero_gap` are satisfiable with a
non-zero shift, so the theorem is not vacuous. -/
example : ∃ shift alphaShift deltaStruct deltaResid gap : ℝ,
    shift = alphaShift + deltaStruct + deltaResid ∧ |deltaResid| ≤ gap ∧ gap = 0 ∧
      shift ≠ 0 :=
  ⟨2, 1, 1, 0, 0, by norm_num, by norm_num, rfl, by norm_num⟩

/-! ## The whole statement, for the program indexed by the partitions of `n`

Parts 1 and 2 come from `QOU.Confinement.GoldmanTucker.PartitionLP.strict_complementary_optimum`
(Farkas → strong duality with attainment → Goldman–Tucker); part 3 is
`theorem_2_shift_decomposition_of_zero_gap` fed with the zero gap of part 1. The only
hypothesis is `b ≥ 0`, which is in the statement of the program. -/

open QOU.Confinement.GoldmanTucker.PartitionLP in
/-- **`prop:confinement-nf-partial-proof`, all three parts.** For the program in the
variables `t_λ`, `λ ⊢ n`, maximising `∑ c_λ t_λ` subject to `t ≥ 0`, `∑ t_λ ≤ 1` and
`a_λ ⋅ t ≤ b_λ` with `b ≥ 0`, there are a primal optimum `t` and a dual optimum `(u, y)`
such that
1. (`T₃`) the duality gap is zero;
2. (`T₁`) every `λ` whose constraint is tight at every primal optimum is in the active set
   `{λ : y_λ > 0}`;
3. (`T₂`) a shift decomposition `shift = α + Δ_struct + Δ_resid` with
   `|Δ_resid| ≤ duality gap` (Sub-lemma 2.1, a hypothesis) has `shift = α + Δ_struct`. -/
theorem confinement_nf_partial_proof (n : ℕ) (c : n.Partition → ℝ)
    (a : n.Partition → n.Partition → ℝ) (b : n.Partition → ℝ) (hb : ∀ l, 0 ≤ b l) :
    ∃ t u y, PrimalOptimal c a b t ∧ DualOptimal c a b u y ∧ dualityGap c b t u y = 0 ∧
      (∀ l, (∀ t', PrimalOptimal c a b t' → Tight a b t' l) → l ∈ activeSet y) ∧
      ∀ shift alphaShift deltaStruct deltaResid : ℝ,
        shift = alphaShift + deltaStruct + deltaResid →
        |deltaResid| ≤ dualityGap c b t u y → shift = alphaShift + deltaStruct := by
  obtain ⟨t, u, y, ht, hy, hgap, hact⟩ := strict_complementary_optimum (c := c) (a := a) hb
  exact ⟨t, u, y, ht, hy, hgap, hact, fun shift α δs δr hdec hres =>
    (theorem_2_shift_decomposition_of_zero_gap shift α δs δr _ hdec hres hgap).2⟩

open QOU.Confinement.GoldmanTucker.PartitionLP in
/-- The "in particular" of part 2: a Wedderburn maximiser `lamStar` whose constraint is
tight at every primal optimum is in the active set of the dual optimum of
`confinement_nf_partial_proof`. -/
theorem maximizer_mem_activeSet (n : ℕ) (c : n.Partition → ℝ)
    (a : n.Partition → n.Partition → ℝ) (b : n.Partition → ℝ) (hb : ∀ l, 0 ≤ b l) :
    ∃ u y, DualOptimal c a b u y ∧ ∀ lamStar : n.Partition,
      (∀ t', PrimalOptimal c a b t' → Tight a b t' lamStar) → 0 < y lamStar :=
  tight_everywhere_mem_activeSet (c := c) (a := a) hb

end QOU.BraidKnot.ConfinementNFPartial
