# Wake relational spectrum on the highest-weight causal cover: preregistration (backup to the path graph; issue #13928, PR #13929)

Written and committed before the probe ran. Scope (a); Conditional on P2′ (single weight family κ); nothing wired; no measured value enters. Follows the path-graph negative in `PREREGISTRATION.md`.

## Graphs (fixed now), from the corpus
`QOU/PreTranscription/T0HighestWeightFiltration.lean` and `T0HighestWeightCausalCover.lean` (PR 13894): the PBW exponent vectors m ∈ ℕ^r are the causal prefix lattice (coordinatewise order), `lower m i = m + e_i` is one causal step, depth = Σ m_i. The relational graph is its Hasse diagram (edges = lowering steps, unit weights, the single κ).
- C(r, n): vertices {m ∈ ℕ^r : depth m ≤ n} (the depth-filtration level F_n), r = 1, 2, 3, n = 1, 2, 3, 4. (r = 1 is the path graph of the previous run, kept as the control.)
- B(r, n): the box {0..n}^r (Cartesian product of paths, exact eigenvalues λ_{j1}+…+λ_{jr}), r = 2, 3, n = 1, 2, 3, 4.
Rank r = 3 is the number of positive roots of sl3 (the Verma case); r = 2 is a rank-two commuting pair; no other r. The Reeb time-flow enters only as the direction of the lowering step, which is an orientation, not a weight, so it does not change the (symmetric) Laplacian; a directed or weighted-by-q^depth variant is **not** run.

## Quantities and comparators (same as before)
r = λ / (2 c_q²), c_q = 1/(q−1), proton pin 1.1099785827513808; report λ₁ (first nonzero) and λ_max. Comparators: ħ_q, ħ_q², q−1, |Q| = (q−1)²/q, 1/c_q² = (q−1)². Tolerance 1 %. Hits with λ exactly 2 are the identity r = 1/c_q² and are **not counted**; likewise λ = 1 is r = ½(q−1)², no comparator.

## Selection hazard (counted before running)
Spectral values: C: 3 r × 4 n = 12 graphs, B: 2 × 4 = 8; 20 graphs × 2 (λ₁, λ_max) = 40, times 5 comparators = 200 pair tests (r=1 controls re-use the earlier 12, so 200 is an upper bound). Chance per pair about 0.3 %, so about 0.6 hits expected; fewer than 2 non-identity hits is no evidence.

## Predictions
P1: maximum degree is 2r, so λ_max ≤ 4r ≤ 12 and r ≤ 0.073: still entirely sonic, no crossover. P2: no non-identity hit beyond chance. P3: λ₁ shrinks with n (as 1/n²) so no λ₁ lands a comparator systematically.
