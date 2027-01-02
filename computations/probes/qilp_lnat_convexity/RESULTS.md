# Results: L♮ convexity of the reading-3 q-ILP cost

Run after the preregistration commit. Exact integers; feasibility from the exact q-ILP probe.
Run: `PYTHONPATH=computations python3 computations/probes/qilp_lnat_convexity/probe.py`.

| check | result |
|---|---|
| feasible states | 40 of 1944; optimum 30 at (3,3,3,1,2), (3,3,3,2,1) |
| shape of the feasible set | a product: k_i ∈ {3,6} for each of the three strands, times M = {(1,2),(2,1),(2,2),(2,3),(3,2)} for (m0,m1); 2³·5 = 40 |
| C1 midpoint convexity | **716 of 780 pairs violate** (P1 holds). Example: (1,2),(2,1) in M has floor midpoint (1,1), infeasible |
| C2 local minima, L♮ steps | 16, of which **14 are not global** (P2 holds). Example: (6,6,6,1,2), cost 48 |
| C3 local minima, coordinate steps | the same 14 false minima (P3 fails: L♮ steps do no better here) |

Meaning. The cost is not discretely convex on this set, so a walk that only moves to
neighbouring states can stop at cost 36, 42 or 48. The k-coordinates are feasible only at
multiples of 3, so every unit step out of a feasible state is infeasible.

What does land on the optimum is elimination: the set is a product, and the least cost is the
sum of the per-factor least costs (3+3+3 times 2, plus 4·3 = 30). That is the Lean theorem
`min_product` (and `min_sigma` for the general nested case) in
`QOU/FluidDynamics/WickStepPressure.lean`, which uses no convexity.
