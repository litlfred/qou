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

Every even rule-Q folding word reads out an amphichiral word (`ruleQ_amphichiral`). Names of
closures are standard identifications (cited). Probe: `computations/knots/qtet_fold_ribbon_probe.py`.
Add a row whenever a new folding word is studied.
