# Two-ended projector share u = 2·tr P₀ = 2/[2]² (preregistration)

Date 2026-12-18. Thread "Derive the missing strong binding" (bean qou-h1e0). Owner 14:40Z: "push next on qou-h1e0 search".
Committed before any score is computed. Follows `projector_bond_share` (arm Q, 34.0 %).

## Derivation (Lean `QOU/Nuclear/TwoEndedProjectorShare.lean`, ring-first, no measured value)
- Reading (class `BondEnergyCountsBothEnds`, no instance): a bond's energy share is the sum of its two ends' occupancies.
- `two_ended_budget_six`: the P1 + P2 per-end budget 3 at degree 12 is the bond budget 6 (W6). The PortBudgetClash
  compares a per-bond share with a per-end budget; under this reading the two counts agree.
- `two_ended_projector_share`: with tr P₀ at each end, (q²+1)²·u = 2q².
- `two_ended_share_le_half`, `two_ended_share_eq_half_iff`: 2u ≤ 1 for every q, equality iff q² = 1.
  So production's ½ is the q = 1 value of this share.

## Arms (same table and conventions as projector_bond_share)
- P: production ½ (control 6.107 %). T: tr e (control 6.387 %). Q: tr P₀ (control 34.0 %).
- Q2: u = 2/[2]² = 0.49460 on every edge.

## Predictions (before the run)
- Q2 mean absolute error 6.5–6.9 % (u is 1.08 % below ½; T at 0.54 % below gave +0.28 points).
- Q2 underbinds in every band (signed median < 0).

## Interpretation
No score promotes anything. Q2 tests what the reading changes; it is not chosen by its error. The share stays a
reading until the two-ended energy count is derived.
