# Folding words: the recipe for each link traced by a q-tetrahedron fold chain

Owner, 2026-12-03: *"we should keep track of that "folding word". that is the exact recipe for a
particluar entabglement."* Mathematics only. The readout (hinge side = slot, orientation = sign) is
a chosen dictionary, not derived (see `QOU/BraidsAndKnots/QTetFoldRibbon.lean` §3).

A folding word is a list of fold steps `(side, orient)`: the strip side the hinge leans to and the
orientation (±1) of the q-tetrahedron the fold adds. Lean type: `QTetFoldRibbon.FoldingWord`.

| Name (Lean) | Folding word | Braid readout | Closure | det | Components | Status |
|---|---|---|---|---|---|---|
| `ruleQFold 2` | (0,+)(1,−) | σ₀σ₁⁻¹ | unknot (one stabilisation of σ₀) | 1 | 1 | proved (stabilisation) |
| `figureEightFold` = `ruleQFold 4` | (0,+)(1,−)(0,+)(1,−) | (σ₀σ₁⁻¹)² | figure-eight 4₁ | 5 | 1 | proved |
| `borromeanFold` = `ruleQFold 6` | ((0,+)(1,−))³ | (σ₀σ₁⁻¹)³ | Borromean rings | 16 | 3 | proved |
| `ruleQFold 8` | ((0,+)(1,−))⁴ | (σ₀σ₁⁻¹)⁴ | 8₁₈ | 45 | 1 | probe |
| `ruleQFold 10` | ((0,+)(1,−))⁵ | (σ₀σ₁⁻¹)⁵ | 10₁₂₃ | 121 | 1 | probe |
| `leptonFold` = `vertexChain [0,0,1]` | (0,+)(1,−)(0,+)(1,−)(1,+)(2,−) | V₀²V₁ = σ₀σ₁⁻¹σ₀σ₁⁻¹σ₁σ₂⁻¹ (6 strands) | Hopf link {0,2,3}∪{1} ⊔ two unknots | 0 (split; Hopf piece 2) | 4 | word: corpus γγ lepton word; components + linking proved; fold chain conditional on C-FW1 (not one strip) |
| `betaFinalFold` = `vertexChain [0,0,0,3,3,4]` | ((0,+)(1,−))³ (3,+)(4,−)(3,+)(4,−)(4,+)(5,−) | V₀³ ⊗ V₃²V₄ (9 strands) | Borromean ⊔ Hopf ⊔ 2 unknots | 0 (split; pieces 16, 2, 1, 1) | 7 | alternating + components proved; steps 6–11 conditional on C-FW1; reading: β-decay final state p ⊗ (e⁻ ⊔ ν̄ ⊔ 0₁) |

Every even rule-Q folding word reads out an amphichiral word (`ruleQ_amphichiral`). Names of
closures are standard identifications (cited). Probe: `computations/knots/qtet_fold_ribbon_probe.py`.
Add a row whenever a new folding word is studied.

**β-decay channel (`QOU/BraidsAndKnots/BetaDecayFoldingWord.lean`).** The nucleon core of the
9-strand channel is `borromeanFold` (proton and neutron share it; `d → u` is a strand relabel, no
fold). Every γγ word is a folding word with the forced alternating orientations, but the lepton
word `V₀²V₁` leaves the single strip at fold 4 (the unit restarts one slot up), so its fold chain
needs conjecture class C-FW1 `FoldSlotShift`. The decay is steps 6–11 only under the split-vacuum
reading; under R1 it adds no fold. The W word `σ₀⁴` and the electron word `σ₀σ₁σ₀` are not folding
words (two positive letters in a row). Visualizer data: `/mnt/project-files/beta-decay-folding-word/beta-final-fold.json`.
