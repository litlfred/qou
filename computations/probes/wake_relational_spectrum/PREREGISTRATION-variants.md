# Wake relational spectrum, two variants: preregistration (issue #13928, PR #13929)

Written and committed before the probe ran. Scope (a); Conditional on P2′; nothing wired; no measured value. Graphs: the causal-cover truncations C(r,n), r = 1..3, n = 1..4 of `PREREGISTRATION-causal-cover.md` (12 graphs). Same comparators (ħ_q, ħ_q², q−1, |Q|, 1/c_q²), tolerance 1 %, r = λ/(2c_q²), q = 1.1099785827513808.

## V1: q^depth edge weights (symmetric)
Edge m → m+e_i carries weight q^{s·depth(m)} for s = +1 and s = −1 (both signs declared). Weighted Laplacian; report λ₁, λ_max.

## V2: directed Reeb-flow operator (non-symmetric)
L_dir = D_out − A with A[m, m+e_i] = w the lowering step (orientation = direction of causal time), w = 1 (V2a) and w = q (V2b, one Reeb factor q per tick). Report: eigenvalues (and their reality), σ_max and the smallest nonzero singular value of L_dir (the quantities that control a non-normal operator), and the departure from normality ‖L L^T − L^T L‖_F.

## Predictions (fixed now)
P1 (V2, from acyclicity): L_dir is triangular in any topological order, so its eigenvalues are exactly the weighted out-degrees w·outdeg(m) ∈ {0, w, …, r w}: real, integer (V2a) or integer multiples of q (V2b), and independent of n except for multiplicity. The orientation changes the singular values, not the eigenvalues.
P2: σ_max(L_dir) < 4 r w, so r = σ/(2c_q²) < 0.1 (w=q): sonic everywhere.
P3 (V1): λ_max ≤ 4 r max-weight q^{n·s}; with q^{4} = 1.518, still r < 0.15. No crossover.
P4: no non-identity hit beyond chance.

## Selection hazard (counted before running)
V1: 12 graphs × 2 signs × 2 values = 48; V2: 12 × 2 weights × 3 values (λ_max, σ_max, smallest nonzero σ) = 72. 120 values × 5 comparators = 600 pair tests; chance per pair ≈ 0.3 % ⇒ about 1.8 hits expected. λ = 2 against 1/c_q² is an identity (not counted); for V2b, λ = k·q against comparators is also an identity only if a comparator equals k q (c_q²)/... not expected; any hit is reported and tested for being an identity.
