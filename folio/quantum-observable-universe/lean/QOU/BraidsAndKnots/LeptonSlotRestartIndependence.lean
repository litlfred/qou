import QOU.BraidsAndKnots.LeptonSixFolds

set_option autoImplicit false

/-!
# QOU.BraidsAndKnots.LeptonSlotRestartIndependence

**The lepton slot restart is not a consequence of N18 or N24** (linkage table L5, 2026-12-07).

`LeptonSixFolds.LeptonSlotRestart Traced` is a hypothesis on a predicate `Traced` on folding words
(which fold chains a rotation-glued q-tetrahedron chain traces). Piece-locality N18 and the vacuum
form N24 are hypotheses on the mass functional; neither mentions `Traced`. So they hold or fail
independently of the choice of `Traced`, and they cannot imply the class. This file records the
non-trivial half: there are predicates that obey the proved orientation law and trace the single
strip, yet fail the restart. Hence the restart carries content of its own, beyond the fold product
split `foldProduct_betaFinalFold_split` (which is N18 on `⊔` at word level, over any commutative
ring).

* `stripOnly`: traced = alternating and at most four folds long.
* `stripOnly_strip`, `stripOnly_faithful`: it traces the strip and obeys the orientation law.
* `not_leptonSlotRestart_stripOnly`: it fails the restart at slot `1`.

Combinatorics only; no measured value.
-/

namespace QOU.BraidsAndKnots.LeptonSlotRestartIndependence

open QOU.BraidsAndKnots.QTetFoldRibbon
open QOU.BraidsAndKnots.BetaDecayFoldingWord
open QOU.BraidsAndKnots.LeptonSixFolds

/-- Traced means: alternating, and at most four folds (the single strip and its prefixes). -/
def stripOnly (fw : FoldingWord) : Prop := Alternating fw ∧ fw.length ≤ 4

theorem stripOnly_strip : stripOnly (ruleQFold 4) := by
  refine ⟨?_, by decide⟩
  unfold Alternating
  decide

theorem stripOnly_faithful : ∀ fw : FoldingWord, stripOnly fw → Alternating fw :=
  fun _ h => h.1

/-- The strip-only predicate obeys the strip and the orientation law but not the restart. -/
theorem not_leptonSlotRestart_stripOnly : ¬ LeptonSlotRestart stripOnly := by
  intro h
  have h6 := h.restart_slot_one (ruleQFold 4) stripOnly_strip ⟨2, by decide⟩
  have : (ruleQFold 4 ++ vertexFold 1).length ≤ 4 := h6.2
  revert this
  decide

end QOU.BraidsAndKnots.LeptonSlotRestartIndependence
