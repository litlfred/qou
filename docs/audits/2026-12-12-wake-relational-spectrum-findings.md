# Wake relational spectrum: findings (2026-12-12)

Preregistration committed first: [`PREREGISTRATION.md`](../../computations/probes/wake_relational_spectrum/PREREGISTRATION.md) (`48d2823d2`). Probe and output: `computations/probes/wake_relational_spectrum/probe.py`, `probe.out.txt`. Scope (a), Conditional on P2′ (single weight family κ); nothing wired; no measured value enters. Companion to [`2026-12-12-wake-dual-of-dispersion.md`](2026-12-12-wake-dual-of-dispersion.md).

## Result: negative, as preregistered (P1, P2, P3 all hold)
Exact spectra of the fusion-level path graph G1 (unit weights, free ends), λ_j = 2 − 2cos(jπ/(n+1)); integer characteristic polynomials in `probe.out.txt`:

| n | spectrum |
|---|---|
| 1 | 0, 2 |
| 2 | 0, 1, 3 |
| 3 | 0, 2−√2, 2, 2+√2 |
| 4 | 0, (3−√5)/2, (5−√5)/2, (5+√5)/2, (3+√5)/2 |
| 5 | 0, 2−√3, 1, 2, 3, 2+√3 |
| 6 | 0, 0.198062…, 0.753020…, 1.554958…, 2.445042…, 3.246980…, 3.801938… |

G2 (q-triangle, weights 1, q, 1/q): nonzero eigenvalues are the roots of λ² − Sλ + T with S = 2(1+q+1/q), T = 3(q+1+1/q); at the proton pin λ₁ = 2.829763375, λ_max = 3.192030358.

Crossover scale 2c_q² = 165.354 (c_q = 1/(q−1)). Every eigenvalue is below 4, so r = λ/(2c_q²) ≤ 0.0230 (max at G1 n=6, λ_max). **The whole filtration sits in the sonic regime: the dispersive term λ²/2 is under 2.3 % of c²λ, there is no crossover and no ripple length inside F_n.**

## The two "hits" are tautologies, not results
Two of 70 pair tests landed within 1 %: G1 n=1, λ = 2, against the comparator 1/c_q². Because r = λ/(2c_q²), λ = 2 gives r = 1/c_q² identically, at any q. The two hits are the same fact counted under λ₁ and λ_max (n=1 has one nonzero eigenvalue). Chance expectation was about 0.2; the real count after removing the identity is 0. No candidate length falls out.

## What this says for the length question
In κ-units the filtration has no scale of its own near c_q. To reach a crossover the unit of κ would have to be rescaled by about 40 (λ_max ≈ 4 against 2c_q² = 165), and that factor is the open unit of κ (M1/M3 of the units audit): not derived. The probe therefore cannot be used to select it, and I did not try.

## Not shown
Only two graphs were tried, both chosen by me; "causal filtration" has no corpus definition, so G1 is the fusion-level filtration by choice. Weighted variants (quantum-dimension weights, Dirichlet ends) and larger n were not run.

## Backup: the highest-weight causal cover (PR 13894), preregistered `82f4bf10c`
The corpus does define the filtration (`T0HighestWeightFiltration`, `T0HighestWeightCausalCover`): PBW exponent vectors m ∈ ℕ^r in the prefix order, lowering step = one causal step, depth = filtration degree. The first section's "no corpus definition" caveat is therefore **superseded**: G1 above is the r = 1 case (a chain), kept as the control. Preregistration: `PREREGISTRATION-causal-cover.md`; probe `probe_causal_cover.py`, output `probe_causal_cover.out.txt`.

Graphs: depth-truncated Hasse diagrams C(r,n) for r = 1..3, n = 1..4, and boxes B(r,n) for r = 2,3, n = 1..4; unit weights (the single κ). Selected values (40-digit numerics; only the r = 1 and the box rows are exact closed forms, since B is a Cartesian product of paths with λ = Σ(2−2cos(jπ/(n+1)))):

| graph | |V| | λ₁ | λ_max |
|---|---|---|---|
| C(2,4) | 15 | 0.267949192431 | 6.50399071380 |
| C(3,2) | 10 | 0.622797146027 | 6.12488541976 |
| C(3,4) | 35 | 0.310901009916 | 8.79038545909 |
| B(2,4) | 25 | 0.38196601125 | 7.2360679775 |
| B(3,4) | 125 | 0.38196601125 | 10.8541019662 |

(all 20 graphs in the output file). **Result, negative, P1–P3 hold:** λ_max ≤ 10.85, so λ/(2c_q²) ≤ 0.0656; every level is sonic, no crossover. Of 200 pair tests, 4 are the λ = 2 identity (r = 1/c_q², not counted) and **0 are non-identity hits** (chance expectation about 0.6). The causal cover's extra rank raises λ_max (max degree 2r) but only by a factor of about 3, far short of the 40 needed. No length falls out; the open unit of κ is untouched.

Not run: the directed Reeb flow (orientation does not change a symmetric Laplacian), q^depth weights, larger n or r, Dirichlet ends.

## Two variants left open: q^depth weights and the directed Reeb operator (preregistered `fd8332c2e`)
Preregistration: `PREREGISTRATION-variants.md`; probe `probe_variants.py`, output `probe_variants.out.txt`; graphs C(r,n), r = 1..3, n = 1..4; same five comparators, tolerance 1 %. 120 values, 600 pair tests, about 1.8 chance hits expected.

**V1, edge weight q^{±depth}** (symmetric): λ_max ranges up to 11.03 (C(3,4), s = +1) and 7.24 (s = −1), so r = λ/(2c_q²) ≤ 0.0667. Sonic everywhere, no crossover (P3 holds). Positive weights widen the top of the spectrum by about 25 % at n = 4 and shrink λ₁ (0.400 against 0.311 unweighted, slightly higher): not near the factor of about 40 needed.

**V2, directed Reeb-flow operator** L_dir = D_out − A, A the lowering step with weight w = 1 (V2a) and w = q (V2b):
- P1 confirmed to 40 digits: **eigenvalues equal the weighted out-degrees exactly, all real** (deviation 0, max |Im| 0). The graph is acyclic, so L_dir is triangular in a topological order; orientation changes no eigenvalue. Largest eigenvalue r·w (3.0 and 3.330 at r = 3).
- Orientation does show in the singular values and non-normality: σ_max = 5.064 (V2a) and 5.621 (V2b) at C(3,4), against λ_max = 3 and 3.330; the departure from normality ‖LLᵀ − LᵀL‖_F grows with n (26.83 and 33.06 at C(3,4)); the smallest nonzero singular value falls with n (1.969 and 2.185). So a transient-growth (pseudospectral) effect exists, which the eigenvalues cannot see. Even σ_max/(2c_q²) ≤ 0.034, so it too is sonic.
- P2 holds: σ_max < 4rw everywhere.

**Hits:** of 600 pair tests, 8 are the λ = 2 identity (r = 1/c_q²) and **0 are non-identity** (expectation 1.8 by chance). Nothing selects a length. Negative, as preregistered; both stay Conditional on P2′.

Not run: complex or twisted Reeb phase (Wick continuation u = e^{iθ}), non-unit weights other than q^{±depth}, r > 3, n > 4. The pseudospectral reading of σ_min was not analysed beyond the numbers.
