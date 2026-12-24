# Preregistration: forward-only vs forward+backward on H4, H5, and the cost-sign check (2026-12-05)

Written and pushed before running forward_only_h4h5_probe.py. Scope (a). Nothing wired. Follows PREREGISTRATION-ILP.md (H3 result: REFUTED, A+- strictly cheaper at L=2,3,4).

## Setup (same rules as H3)
- Irreps of H_n(q), eigenvalues q and -1/q, built in seminormal form for all two-row shapes: n=4: (4),(3,1),(2,2); n=5: (5),(4,1),(3,2). Shapes with >=3 rows have y=0 under convention D and are skipped (as (1^3) was).
- y_lambda = [n-2k+1]_q / delta^n for shape (n-k,k), delta = q+1/q (Jones weights; reproduces the n=3 values).
- Letters (g,d) = sigma_g + d h I, d in {0,-1}. A+ = d=0 only; A+- = d in {0,-1}; A- = d=-1 only. Words of length L=2,3,4, all generators 1..n-1, exhaustive.
- Feasibility: chi_lambda(word) >= -1e-30 on every shape with y>0. Cost: O'Hara E(w) = sum_{i<j} tr_M(w_i w_j)/sep^2, cyclic separation.
- Controls (must pass or stop): Hecke quadratic and braid relations on the irreps (err < 1e-40); tr_M(1)=1; tr_M(xy)=tr_M(yx); Markov property tr_M(sigma_{n-1} x) = z_D tr_M(x) for x in H_{n-1}, and where the native-free tr_at engine accepts the word, equality with it.

## Tests and outcome rules
- T-A (blocks): for each n in {4,5} and each L: SUPPORTED iff A+- optimum (min E over feasible words) equals A+ optimum within 1e-12 and no tie has a backward letter. REFUTED iff A+- optimum is strictly lower for some L, or A+ has no feasible word.
- T-S1 (sign / asymmetry): compare min E over A- against min E over A+, for n=3,4,5. If A- < A+ at every (n,L), the preference for backward letters is a property of the bar-asymmetry of tr_M at convention D (cost, not physics preference).
- T-S2 (bar-symmetrised cost): E_sym(w) = (E(w)+E(bar w))/2, where bar swaps d=0 and d=-1 letter by letter. Feasibility unchanged (feasible in the word itself). Forward-only is "forced up to the symmetric cost" iff the A+- optimum of E_sym equals the A+ optimum of E_sym at every (n,L). Otherwise the backward preference survives symmetrisation.
- Report each test separately. No tuning after seeing results; any control failure is reported, not repaired silently.

## Not covered
Words longer than 4, the 11-letter elements, shapes with >=3 rows (y=0), any contact/port term (the corpus ILP has none).
