# Preregistration: what is the bound weight W for a diatomic (place 1)

Stacked on PR 13851 (uses `BoundKnotEquilibriumDerivatives`). Scope (a). Nothing wired, no ACCURACY row, no measured value in any proof.

Question. In the bound-knot gas law `Z = V^N W(V)` the equilibrium volume is the root of `B = (n+1)W + V W'`. What weight W does a bonded strand pair carry?

Candidate (committed before any scoring). W built from the Hecke channels alone, one parameter: `W = X - mu`, mu in {P = q + qi - 2, q - 1, hbar_q}. Lean (`BoundKnotWeightLinear`): the root is `v = (n+1) mu/(n+2)`.

Predictions, fixed now.
- P1. The channel-only weight gives one length per strand count n and no dependence on the atoms, so it cannot reproduce the HCl/HBr/HI spread at equal n (the bond-order result of 2026-12-12 already shows the same-n spread).
- P2. v/mu depends on n only: 1/2 (n=1), 2/3 (n=2), 3/4 (n=3).
- P3. Molecule dependence must therefore enter through a module, not the channel eigenvalue. Next preregistration (not yet run): the quantum dimension and q-weight-lattice norm of the valence module (owner suggestion 2026-12-12: lengths from the modules the characters act on, and their q-lattice versions).

Not claimed: that W is the diatomic Gibbs factor, or that v is a bond length.
