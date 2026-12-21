# Projector bond share s = tr P₀ = 1/[2]² (preregistration)

Date 2026-12-18. Thread "Derive the missing strong binding" (bean qou-h1e0, W6). Owner question 14:37Z: "Does a bond's share
see e or the idempotent P₀ (e = [2]P₀)?" Committed before any score is computed.

## Derivation (Lean `QOU/Nuclear/ProjectorBondShare.lean`, ring-first, no measured value)
- `projector_shares_sum_one`: tr P₀ + tr P₁ = 1 (1/[2]² + [3]/[2]²).
- `projector_share_port_bound`: 4·tr P₀ ≤ 1 for every q, with equality iff q² = 1 (`projector_share_port_eq_iff`).
- `cupcap_share_breaks_port_bound`: 4·tr e > 1 when q² + 1 < 4q.
- Reading (premise, not derived): a bond's share is the Markov-trace probability of its channel projector, P₀.

## Arms (2542 nuclides, rows_cache of binding_error_budget; shell, faces, tets, hinges, Coulomb as there)
- P: production R-b, s = ½ (control; must reproduce 6.107 % mean).
- T: s = tr e = 1/[2] (control; must reproduce 6.387 %).
- Q: s = tr P₀ = 1/[2]² on every edge.

## Predictions (before the run)
- Q underbinds in every band (signed median < 0 in light, medium and heavy).
- Q mean absolute error 20–45 %. Reason: edges carry roughly half of production's strong part, and Q halves them.

## Interpretation
No score promotes or demotes the reading. Q is a comparison row only; nothing is wired without an owner card.
If Q underbinds as predicted, the projector reading needs the missing binding from outside the edge term
(faces, tetrahedra, octahedral cells), which is the qou-h1e0 question.
