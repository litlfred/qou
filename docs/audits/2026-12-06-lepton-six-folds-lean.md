# The six lepton folds, formalized (Lean)

Status: scope (a) bookkeeping plus one conditional class. Nothing here is Derived, no measured value, pin, witness or scored row moves. "Lepton", "proton" name constructions inside the model; the comparison with CODATA is not touched.
Request (owner, via project thread, 2026-12-06): "Formalize the 6 lepton folds."
Lean: `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/LeptonSixFolds.lean`.

## 1. Corpus first and literature

Read, not redone: `QOU/BraidsAndKnots/BetaDecayFoldingWord.lean` (the folding words, class `FoldSlotShift` = C-FW1), `QOU/Nuclear/NineStrandConditionalDischarge.lean` (`leptonWordV0SqV1`, `vacuum6_vs_hopf_closure_distinct`), `QOU/Nuclear/NineStrandBetaAmplitude.lean`, `docs/coordination/folding-words.md`, and, from PR 12481 (branch `claude/decay-tetrahedron-fold-2026-12-06`), `docs/audits/2026-12-06-decay-tetrahedron-fold-twelve.md` sections 4 and 5 (strand counts; quantum versus classical fold weights; its recommended route is a trace over the 6 lepton folds, needing a Lean class for `FoldSlotShift` first). `docs/coordination/strand-count-determination.md` is on that branch only and was not read separately; its content is tabulated in section 4 of the audit above.
Corpus-grep for `FoldSlotShift` / `C-FW1` in `docs/`: two other hits (`docs/design/2026-12-03-gpu-3d-visualization-engine.md`, `docs/audits/2026-12-05-ga-np-folding-qwigner-eckart.md`, not read in full) plus `folding-words.md`; no existing Lean file other than `BetaDecayFoldingWord.lean` names it. `library/INDEX.md` has no brief on folded q-tetrahedra (as in 12454). No external claim is made, so no citation is added.

## 2. What is proved unconditionally (sorry-free, no axiom beyond `propext`, `Classical.choice`, `Quot.sound`)

All by `decide` or short induction from the existing definitions; nothing is asserted.

| statement | theorem |
|---|---|
| the six folds are `(0,+) (1,-) (0,+) (1,-) (1,+) (2,-)`; length 6; 3 positive, 3 negative; adjacent folds have opposite orientation (5 alternations) | `leptonFold_eq_steps`, `leptonFold_length`, `leptonFold_sign_count`, `leptonFold_adjacent_opposite` |
| orientations are rule Q's `(-1)^t` | `leptonFold_orientations` |
| the readout is `V0^2 V1`, in range on 6 strands, generators only 0,1,2; closure has 4 components with the Hopf link (twice-linking 2) | `leptonFold_word`, `leptonFold_closure'` |
| folds 1 to 4 are the figure-eight strip `ruleQFold 4`; folds 5, 6 are `shiftFold 1 (ruleQFold 2)` | `leptonFold_take_four`, `leptonFold_drop_four`, `leptonFold_prefix_ruleQ` |
| folds 5, 6 differ from rule Q in the side | `leptonFold_tail_off_ruleQ` |
| in `betaFinalFold` the core steps 0 to 5 are rule Q; **all six** lepton steps 6 to 11 are off rule Q in the side (the word is shifted three slots) and on rule Q in orientation | `betaFinalFold_core_ruleQ`, `betaFinalFold_lepton_off_ruleQ` |
| `betaFinalFold.take 6 = borromeanFold`, `.drop 6 = shiftFold 3 leptonFold`, `12 = 6 + 6` | `betaFinalFold_core_half`, `betaFinalFold_lepton_half`, `betaFinalFold_six_plus_six` |
| over any `CommRing R` (section 7c): fold product with free weights `wp wm` is `(wp wm)^k` for a gamma-gamma chain of k vertices, `(wp wm)^3` for the lepton word, `(wp wm)^6` for `betaFinalFold`, which factors as core times lepton; the signed sum of any constant weight over a gamma-gamma chain is 0 | `foldProduct_vertexChain`, `foldProduct_leptonFold`, `foldProduct_betaFinalFold`, `foldProduct_betaFinalFold_split`, `foldSignedSum_vertexChain`, `foldSignedSum_leptonFold` |

The signed-sum statement is the exact form of prediction 5 of the 12-fold audit: equal per-fold terms of alternating sign cancel. The fold product is the combinatorial skeleton of a trace over the folds only: `wp`, `wm` are free and no value is selected, so it supplies no weight.

## 3. Which folds need C-FW1

Boundary, by what each fold is:
- **Combinatorial content of all six folds** (side, orientation, gamma-gamma readout, closure): unconditional, section 2.
- **Geometric tracing by a rotation-glued q-tetrahedron chain.** Folds 1 to 4 are rule Q itself (the figure-eight strip). Folds 5 and 6 restart the two-fold unit at slot 1; no corpus rule says where the q-tetrahedron attaches there. Conditional.
- **In `betaFinalFold` all of steps 6 to 11** need restarts at slots 3, 3, 4 (the shifted word is not on rule Q from step 6), so they need the full `FoldSlotShift`, not only the slot-1 restart. This sharpens the earlier statement "steps 6 to 11 are conditional": the lepton word in isolation is conditional only in its last two folds, but inside `betaFinalFold` all six are.

## 4. The conditional class

`LeptonSlotRestart (Traced)` has three hypotheses and no mention of `leptonFold`: the strip of four folds is traced; a traced chain of even length continues with the unit `vertexFold 1`; traced words are alternating. Downstream `leptonFold_traced_of_restart [LeptonSlotRestart Traced] : Traced leptonFold ∧ Alternating leptonFold` derives the conclusion. `leptonSlotRestart_of_foldSlotShift` shows it is implied by C-FW1, so it is weaker. No geometric instance is provided. `leptonSlotRestart_alternating` (a theorem, not an `instance`) shows the class does not contradict the proved orientation law and is not evidence for tracing; `not_leptonSlotRestart_true` shows the class is not satisfied by the trivial predicate. Primary conjecture, chosen dictionary.

## 5. Verification

lean-direct, `lean -DautoImplicit=false -s 65536`, against a rebuilt-from-source cone (31 QOU modules built into a scratch root; Mathlib oleans from the restored `lake-cache/qou-v4-24-0`): exit 0 on `LeptonSixFolds.lean`, `#print axioms` on every theorem above shows no `sorryAx`. Negative control: two false `example`s (`leptonFold.length = 7`, `betaFinalFold.length = 11`) give two errors. Not run: `lake build`, the library sweep, CI (none exists). No content block touched, so no KG JSON-LD node regenerated.

## 6. Not done

The trace over the six lepton folds itself (a derived q-dependent fold weight) is not defined: it needs a choice of `wp`, `wm` that nothing in the corpus fixes, and the 12-fold audit found no variant that reaches a target. The decay reading (6 folds versus 0 under R1) is untouched.
