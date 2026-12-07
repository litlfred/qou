# Preregistration: the bulk share as the mean of the two H_2 idempotent weights (lead left by the integrality no-go)

Committed before the probe runs. Follows `computations/probes/edge_share_integrality_nogo/` (PR 12605): 1/2 is not in R, so a bulk
share 1/2 built from R needs a classical average; 1/2 = (a + b)/2 with a, b in R forces a + b = 1. The H_2 (Hecke, two strands)
idempotent weights p = q^2/(1+q^2) and 1 - p = 1/(1+q^2) are the corpus pair with that property.

## Reading under test (I1)
An edge in two or more tetrahedra carries the mean of the two idempotent weights, (p + (1-p))/2 = 1/2 (the bulk value is
unchanged); an edge in at most one tetrahedron carries the symmetriser weight alone, p. Exact relation (checked in the probe):
z_D = q p, so I1 differs from the wired L1 rule (one-cell share z_D) by one factor q on unshared edges, half the kink q^2 of PR 12352.

## Arms (2542 nuclides, edge buckets of PR 12539 `edge_buckets_cache.json`, same rows and conventions as L1)
- L1 control: one-cell z_D, bulk 1/2. Must reproduce mean 2.906 / weighted 2.139 %.
- I1: one-cell p, bulk 1/2.
- I1m decoy: one-cell 1 - p, bulk 1/2.

## Predictions and bar
Prediction: I1 is worse than L1 on both mean and weighted error (the one-cell share drops from about 0.61 to about 0.55), and
I1m is far worse. Bar for calling I1 a viable reading: weighted error within 0.10 points of L1. If I1 fails the bar, the
idempotent-pair reading gives the bulk 1/2 but not the one-cell value, and the missing piece is pinned to a single factor q.
mpmath 30 dps; AME enters only the scoring, never a proof. Nothing wired.
