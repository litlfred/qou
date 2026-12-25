# Wake relational spectrum: preregistration (issue #13928, PR #13929)

Written and committed before the probe ran. Scope (a); nothing wired; Conditional on the single-weight premise P2′ of docs/audits/2026-12-12-wake-dual-of-dispersion.md.

## Question
On finite filtration levels F_n, what are the exact eigenvalues λ_j of the relational Laplacian, and does any QOU length candidate fall out of ω² = c²λ + λ²/2 (crossover λ* = 2c²)?

## Graphs (fixed now)
- G1: fusion graph of V_1 on Rep U_q(sl2) truncated at spin level n (path V_0..V_n, unit weights, free ends): the first n+1 vertices, n = 1..6. Exact: λ_j = 2 − 2cos(jπ/(n+1)), j = 0..n.
- G2: the q-triangle facet, three vertices, weights 1, q, 1/q (corpus note 2026-12-04 facet q-spiral), exact in q.
No other graph is tried. "Causal filtration" has no corpus definition (grep of folio/ finds none); G1 is the filtration by fusion level and this is a **choice**, not a derivation.

## Quantities
r_j = λ_j / (2 c_q²), c_q = 1/(q−1), at q₀ proton pin 1.1099785827513808. Report λ_1 (first nonzero) and λ_max for each graph.

## Comparators (fixed now, 5)
ħ_q = (q−1)/q; ħ_q²; (q−1); |Q| = (q−1)²/q; 1/c_q² = (q−1)².
Tolerance 1 % relative on r. No measured value enters.

## Selection hazard (counted before running)
Trials: G1 n = 1..6 × {λ_1, λ_max} = 12; G2 {λ_1, λ_max} = 2; total 14 spectral values × 5 comparators = 70 pair tests. A pair hits with chance about 2 % ÷ (ln 10³ ≈ 6.9) ≈ 0.3 % for a log-uniform value over 3 decades, so about 0.2 hits expected by chance; one hit is not evidence, two hits at the same n would be.

## Predictions
P1: every r is below 0.03 for G1 (λ ≤ 4, 2c² = 165.4): the whole filtration is in the sonic regime, so no crossover and no ripple length falls out. P2: G2 likewise (λ of order q). P3: no comparator hit beyond chance.
