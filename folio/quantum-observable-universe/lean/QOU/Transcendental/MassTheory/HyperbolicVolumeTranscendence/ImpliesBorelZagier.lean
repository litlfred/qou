import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesSingleIrrational
import QOU.BraidsAndKnots.KnotTheory
import QOU.BraidsAndKnots.KnotRegistry
import QOU.LiftingDescent.YekutieliTriple
import QOU.MassTheory.ArchimedeanMassFormula
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `HyperbolicVolumeTranscendence`, step 7 of 7: `implies_borel_zagier`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 implies_borel_zagier
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- Algebraic independence implies ℚ-linear independence.

    DIAGNOSTIC: the witness construction uses a 3-element `Finset`
    expansion `{(1,0,0), (0,1,0), (0,0,1)}` together with an
    indicator `f` whose support equals `S`.  The two intermediate
    obligations — `hf_supp` (`f` vanishes off `S`) and `hf_sum`
    (the weighted sum equals zero) — both require carefully
    matched `simp` rewrites against current Mathlib (`Ne.def`,
    `decide_True`, `Prod.mk.injEq` lemma names have churned
    repeatedly).  Closing them robustly requires either:
    1. switching to `Fin 3 → ℚ` and `Fin.sum_univ_three`, which
       avoids `Finset.insert` decidability; or
    2. defining `S` as `Finset.image` of `Fin 3` to give a clean
       cardinality-3 witness.
    Sorry retained pending refactor to a Fin-indexed witness. -/
theorem implies_borel_zagier
    [_hvi : HyperbolicVolumeIndependence] :
    BorelZagierQOU where
  linear_independent := by
    intro a₁ a₂ a₃ h
    -- Ref: [borel1974] manuscript Chapter 5 — Borel-Zagier
    -- Witness: 3-element finset S = {(1,0,0),(0,1,0),(0,0,1)} with
    -- coefficient function f assigning a₁,a₂,a₃ to each triple.
    let S : Finset (ℕ × ℕ × ℕ) :=
      {((1 : ℕ), (0 : ℕ), (0 : ℕ)), ((0 : ℕ), (1 : ℕ), (0 : ℕ)),
       ((0 : ℕ), (0 : ℕ), (1 : ℕ))}
    let f : ℕ × ℕ × ℕ → ℚ := fun ijk =>
      if ijk = ((1 : ℕ), 0, 0) then a₁
      else if ijk = ((0 : ℕ), 1, 0) then a₂
      else if ijk = ((0 : ℕ), 0, 1) then a₃
      else 0
    -- f vanishes outside S
    have hsupp : ∀ ijk, ijk ∉ S → f ijk = 0 := by
      intro ijk hijk
      simp only [S, Finset.mem_insert, Finset.mem_singleton] at hijk
      push_neg at hijk
      simp only [f, if_neg hijk.1, if_neg hijk.2.1, if_neg hijk.2.2]
    -- Expand S.sum and evaluate f at each point
    have hmem1 : ((1 : ℕ), 0, 0) ∉
        ({((0 : ℕ), (1 : ℕ), 0), ((0 : ℕ), 0, (1 : ℕ))} : Finset _) := by decide
    have hmem2 : ((0 : ℕ), (1 : ℕ), (0 : ℕ)) ∉
        ({((0 : ℕ), (0 : ℕ), (1 : ℕ))} : Finset _) := by decide
    have hsum : S.sum (fun ijk =>
          (f ijk : ℝ) * vol_4_1 ^ ijk.1 * vol_5_2 ^ ijk.2.1 * vol_B3 ^ ijk.2.2) =
        (a₁ : ℝ) * vol_4_1 + (a₂ : ℝ) * vol_5_2 + (a₃ : ℝ) * vol_B3 := by
      simp only [S, f, Finset.sum_insert hmem1, Finset.sum_insert hmem2,
                 Finset.sum_singleton,
                 if_neg (show ¬ ((0 : ℕ), (1 : ℕ), 0) = (1, 0, 0) from by decide),
                 if_neg (show ¬ ((0 : ℕ), 0, (1 : ℕ)) = (1, 0, 0) from by decide),
                 if_neg (show ¬ ((0 : ℕ), 0, (1 : ℕ)) = (0, 1, 0) from by decide)]
      norm_num
      ring
    -- Apply the algebraic independence no_relation axiom
    -- (witness S and f constructed above; hsupp and hsum ▸ h satisfy the hypotheses)
    have hall := _hvi.no_relation S f hsupp (hsum.trans h)
    refine ⟨?_, ?_, ?_⟩
    · have h1 := hall ((1 : ℕ), 0, 0)
      simp only [f, if_pos rfl] at h1
      exact h1
    · have h2 := hall ((0 : ℕ), 1, 0)
      simp only [f, if_neg (show ¬ ((0 : ℕ), 1, 0) = (1, 0, 0) from by decide)] at h2
      exact h2
    · have h3 := hall ((0 : ℕ), 0, 1)
      simp only [f, if_neg (show ¬ ((0 : ℕ), 0, 1) = (1, 0, 0) from by decide),
                 if_neg (show ¬ ((0 : ℕ), 0, 1) = (0, 1, 0) from by decide)] at h3
      exact h3

/-! ## §9  The full chain: tower → faithfulness → independence

Composing propositions 1–2 with the number-theoretic conjectures
gives the Yekutieli bridge theorem. -/

/-! **Yekutieli bridge.** Non-collapse of the brane tower implies
    algebraic independence, via tower decomposition + CS faithfulness.

    Proof status: conjectural class below — requires quantum dilogarithm
    arithmetic control (Nesterenko-type theorem for Li₂ at algebraic
    arguments).

    LaTeX: `\label{rem:yekutieli-transcendence-shadow}` -/
-- Per AGENTS.md §3b: a conjecture in the YekutieliLiftingCondition
-- class is itself the open question.  Pattern 4 narrowing:
-- typeclass binding to a specific Yekutieli witness, rather than a
-- universal axiom.
-- Ref: [yekutieli2015] Yekutieli, Nonabelian multiplicative integration on surfaces

/-! ### Removed 2026-08-30 — self-assuming projections

- `tower_noncollapse_implies_independence` — body was `hi.independence`: the conclusion was the projected field
  verbatim, so the declaration restated its own hypothesis.

**Why removal.** The content stays in the class field each declaration
projected, which asserts the same proposition under the same hypotheses; only
the restatement goes. That is the vacuity ledger's recorded disposition for
this category — *"drop the pseudo-theorem and project the field at use sites"*
— and there were no use sites: each had **zero references anywhere in the
corpus**, including in this file. Bean `qou-z9ws`.
-/


end QOU.Archimedean
