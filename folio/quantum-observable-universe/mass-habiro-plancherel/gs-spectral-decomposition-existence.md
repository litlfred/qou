*For every closed braid $K$ with normal form $T_w \in H_n(R, q_0)$, the categorical mass decomposes as*

$$
  \mathfrak{m}(K, q_0) \;=\; \bigl|\,\mathrm{tr}_M^{(0)}(T_w, q_0)\,\bigr| \;+\; \sum_{\ell = 0}^{\ell(K, q_0) - 1} \mathrm{Res}_{q \to \zeta_\ell}\bigl[\Phi_q \cdot \mathrm{tr}_{M, \ell}(T_w)\bigr],
$$

*where $\mathrm{tr}_M^{(0)}$ is the descended (level-$0$) Markov trace.*

Here $\mathrm{tr}_{M, \ell}$ is the [graded Markov trace on the energy blocks](#prop:graded-trace-block-sum) and $\ell(K, q_0)$ the :refterm[confinement level]{#confinement-level} read from the block terms of the trace. The terms at levels above $\ell(K, q_0)$ are zero ([the residue sum stops at the confinement level](#prop:graded-trace-residue-vanishing)), so the finite range of the sum is not an extra assumption.

Each term $\mathrm{Res}_{q \to \zeta_\ell}[\,\cdot\,]$ is the Habiro evaluation of [the residue-existence conjecture](#conj:gs-residue-at-root-existence), so the statement is conditional on its membership hypothesis at every level in the sum. The terms lie in $\mathbb{Z}[\zeta_\ell]$, and the right side is a real number only if each summand is bar-invariant or the non-real parts cancel; neither is shown. The level $\ell = 0$ of the sum has no primitive root of unity attached and needs a convention, which is open.

**Categorical statement.** The $E_\infty$-pairing of $\mathrm{tr}_M$ with $T_w$ in the filtered Hochschild spectral sequence splits into the smooth liquid-drop part and the shell-correction cyclotomic residues.

**Conjectural status.** A proof requires the graded trace, the membership hypothesis above, and the Habiro–Mittag-Leffler bridge identifying the cyclotomic tail with the residue sum.

**Empirical witness.** Cross-pipeline validation records relative differences at or below $10^{-9}$ on every checkpoint.

*Forward references (Chapter 12C).* The residue split of the graded trace on the confinement filtration is [Graded-trace residue split on the confinement filtration](#prop:graded-trace-residue-split), and the unified mass formula is [Unified mass formula: tower + Frobenius co-Casimir correction](#conj:knot-mass-formula-unified).
