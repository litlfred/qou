# Preregistration: six-port cell budget (W6) on top of the TF edge rule (written before any run)

Issue qou#12610 follow-up, thread "Find the strong-volume binding terms". Scope (a), nothing wired. Same evaluator, table and scores as `computations/probes/edge_link_closure/` (PR 12667).

## Literature and corpus
Corpus only: W6 = `BondUsesOneFundamentalPort` (`BondFundamentalPortConjecture.lean`), route 3 of the strong-volume deficit map (2026-12-05 audit §8): a bond draws one fundamental port, so a nucleon's port budget is 6, not 3. `PortCapOneVsTwoDistinguish` proves the two budgets agree for degree ≤ 3 and differ only for degree ≥ 4. Under the contact budget (PR 12115) edges are already uncapped, so W6 acts only on the face, tetrahedron and hinge cells. Extensive-term audit (2026-12-04): above A = 40 the missing binding is a constant per raw contact. Linked-cluster theorem (Goldstone 1957) for why a cell term is extensive. No held source gives the port count.

## Candidates (one trial each)
- **TF** reference (edge rule from PR 12667, cells on CAP_PORTS = 3).
- **TF6**: TF edges; every cell cap recomputed with CAP_PORTS = 6, i.e. vertex cap min(1, 6/deg), cell cap = k-th root of the product over its k vertices (same form as production).
- **S06**: production edges (1/2), cells on CAP_PORTS = 6 (isolates the cell effect).

## Scores
As PR 12667: mean, weighted, bands, ⁴He, D(nα), mean signed error, residual projection on (A, A^(2/3), (N−Z)²/A, Z(Z−1)/A^(1/3)).

## Bar
W6 is **supported as the extensive term** only if TF6 (i) lowers the residual volume coefficient of TF (+1.71 MeV) to |vol| ≤ 0.5 MeV AND (ii) has weighted error ≤ TF's 2.12 %. Otherwise negative (scope a). A pass would still be a Reading: the port count is not derived.

## Predictions (written now)
(i) At A ≤ 4 TF6 = TF (degree ≤ 3). (ii) In the bulk (degree 12) every cell cap doubles, so cells add an extensive amount; I expect TF6 to over-bind heavy nuclei and fail (ii), with the volume coefficient going negative. (iii) S06 lands between S0 and TF6 in signed mean.
