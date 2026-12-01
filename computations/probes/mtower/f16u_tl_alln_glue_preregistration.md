# F16u pre-registration — glue (C): all-n TL injectivity on F18's `TLDiagram`

2026-12-01, before the Lean. Lead: *"wire step (C) onto TLDiagram from #10718 and F20's ρ …
Goal: all-n injectivity as a Lean theorem."* F20's ρ is not on main yet, so ρ is defined here
from F18's `arcs`, with exactly the formula agreed with F20:

ρ d x y = Π_cups X[x_j, x_j′] · Π_caps E[y_i, y_i′] · Π_through [x_j = y_i],
with X = !![0,−q;1,0] and E = !![0,1;−q⁻¹,0].

## Plan

1. **`pairsGo` facts** (list induction, all lengths), for a balanced word W:
   - every pair (a,b) has a < b, W[a] = true and W[b] = false;
   - the first positions are pairwise distinct, and so are the second positions;
   - every true position is some pair's first position, and every false position some pair's
     second.
2. **Recovery.** W, and hence the diagram, is determined by (cap right-end set, cup right-end set).
3. **Pick.** x_d = 0 at cup right ends (1 elsewhere); y_d = 0 at cap right ends.
   - The diagonal is a product of X[1][0] = 1 and E[1][0] = −q⁻¹, so it is ≠ 0.
   - Off the diagonal, each cup and cap of d′ holds exactly one zero.
   - Key κ = (#cups + #caps)·K − Σ right ends, with K > every right-end sum. It strictly
     decreases off the diagonal (B1 plus the right-end version of B2).
4. **Theorem.** `LinearIndependent 𝕜 (fun d : TLDiagram n n => fun xy => ρ d xy.1 xy.2)` for
   all n and all q ≠ 0, via `linearIndependent_of_triangular` (F16t, restated).

## Decision rule

- PROVEN if it compiles sorry-free with standard axioms.
- Any part that does not close is reported as a named gap, never weakened silently.
