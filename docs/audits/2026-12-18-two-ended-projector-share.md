# Two-ended projector share: production's ½ as 2·tr P₀ (2026-12-18)

Bean qou-h1e0 (W6). Owner tap 14:52Z: "Do both in that order" (first the two-ended reading, then the cell terms).
Lean `QOU/Nuclear/TwoEndedProjectorShare.lean` (no sorry). Probe `computations/probes/two_ended_projector_share/`
(preregistered in commit 8b5f0581bc before any score).

## Literature first
Corpus: `PortBudgetClash` (share ½ at degree 12 needs budget 6; P1 + P2 give 3), `BulkEdgeShare` (per-end occupancy
4s ≤ 1), `BondFundamentalPortConjecture` (W6), `ProjectorBondShare` (tr P₀ = 1/[2]², PR 15460). Jones (1983)
for the projector traces.

## Result
- Reading `BondEnergyCountsBothEnds` (no instance): a bond's energy share is the sum of its two ends' occupancies.
- `two_ended_budget_six`: under it, the P1 + P2 per-end budget 3 at degree 12 is the bond budget 6. The clash in
  PortBudgetClash goes away: W6 counts per bond and P1 + P2 count per end.
- `two_ended_projector_share`, `two_ended_share_le_half`, `two_ended_share_eq_half_iff`: with tr P₀ at each end the
  bond share is 2/[2]² ≤ ½, with equality only at q² = 1. Production's ½ is the classical value of this share.

## Score (comparison only)
Q2 = 2/[2]²: 6.676 % mean (production 6.107 %), underbinding in every band. Both predictions hit.

## What stays open
The two-ended energy count is a reading, not derived. Production's own shortfall (−5 to −11 % signed) is unchanged by
this reading and is the cell-term question.
