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

## Step 2 diagnostic: where production's own shortfall sits (descriptive, no model)
Residual R = B_AME − B_production per nucleon, from `binding_error_budget/rows_cache.json` (2542 nuclides), by A band and
asymmetry I = (N − Z)/A (MeV per nucleon, medians):

| A | I < 0.05 | 0.05–0.15 | ≥ 0.15 |
|---|---|---|---|
| 2–20 | 0.98 | 0.69 | −0.09 |
| 21–40 | 1.11 | 0.94 | 0.43 |
| 41–60 | 1.17 | 1.06 | 0.83 |
| 61–100 | 0.61 | 0.71 | 0.61 |
| 101–150 | 0.64 | 0.55 | 0.42 |
| 151–300 | — | 0.32 | 0.24 |

No cell count tracks R. Per face and per tetrahedron the ratios vary by 50–300 % across bands; face/edge and tet/edge
are nearly constant above A = 20, so a cell term proportional to faces or tetrahedra behaves like the edge term and
cannot produce this shape. R is largest at N ≈ Z and falls with |N − Z| and with A. That is the shape of an
SU(4) (Wigner) quartet term, not of a geometric cell. This is a diagnostic. No term is proposed or fitted here.
