**Conjecture.** The factor $\kappa_{\mathrm{Seifert}}(q) = q^8 / \bigl(\Delta_{T(2,9)}(q)\,\Delta_{T(3,5)}(q)\bigr)$ is the Jacobian of the Chern–Simons Gram form on $H^1$ of the genus-4 Bring surface ($b_1 = 8$), computed by the $8 \times 8$ Seifert pairing.

The determinant ratio is exact (proved symbolically); its reading as the Chern–Simons Gram Jacobian is the open step. Each factor $1/\Delta_K$ is a standard one-loop object: the leading term of the coloured Jones polynomial at large colour (Melvin–Morton–Rozansky, proved by Bar-Natan and Garoufalidis) and, up to $t - 1$, the Reidemeister torsion of the knot complement (Milnor, Turaev), which is the one-loop Chern–Simons term of the abelian flat connection. The prefactor $q^8$ and the orientation are not fixed by that literature.

The fine-structure value built on $\kappa_{\mathrm{Seifert}}$ is parameter-free and misses by about 160 standard deviations as an exact formula, so it is kept only as a labelled backup, not as a conditional prediction (owner, 2026-12-04). This conjecture stays as mathematics.

Lean: class `SeifertIsGramJacobian` and theorem `gramJac_mul_alexander` in [`ConditionalRowConjectures.lean`](../lean/QOU/Observations/ConditionalRowConjectures.lean).
