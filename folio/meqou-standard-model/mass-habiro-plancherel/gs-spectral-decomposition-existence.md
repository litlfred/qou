*This is a reading, not a theorem.* It concerns a closed braid $K$ with normal form $x_K \in H_n(R, q_0)$. One reads the categorical mass as

$$
  \mathfrak{m}(K, q_0) \;=\; \bigl|\,\mathrm{tr}_M^{(0)}(x_K, q_0)\,\bigr| \;+\; \sum_{\ell = 0}^{\ell(K, q_0) - 1} \mathrm{Res}_{q \to \zeta_\ell}\bigl[\Phi_q \cdot \mathrm{tr}_{M, \ell}(x_K)\bigr],
$$

where $\mathrm{tr}_M^{(0)}$ is the descended (level-$0$) Markov trace. The residue terms are not defined, so this is not a mathematical statement yet.

Here $\mathrm{tr}_{M, \ell}$ is the [graded Markov trace on the energy blocks](#meqou-foundations:prop:block-energy-graded-markov-trace) and $\ell(K, q_0)$ the :refterm[confinement level]{#meqou-geometry-and-mass:confinement-level} read from the block terms of the trace. The terms at levels above $\ell(K, q_0)$ are zero ([the residue sum stops at the confinement level](#meqou-foundations:prop:graded-trace-additive-cutoff)), so the finite range of the sum is not an extra assumption.

Read as a Habiro evaluation, the term $\mathrm{Res}_{q \to \zeta_\ell}[\,\cdot\,]$ needs the product to lie in the Habiro ring. [That membership fails](#prop:no-nonzero-habiro-dilogarithm) for some braids at some level, so the terms need another definition. Where the terms exist they lie in $\mathbb{Z}[\zeta_\ell]$, and the right side is a real number only if each summand is bar-invariant or the non-real parts cancel; neither is shown. The level $\ell = 0$ of the sum has no primitive root of unity attached and needs a convention, which is open.

**Categorical form.** In the same reading, the $E_\infty$-pairing of $\mathrm{tr}_M$ with $x_K$ in the filtered Hochschild spectral sequence splits into the smooth liquid-drop part and the shell-correction cyclotomic residues.

**What is missing.** A definition of the residue terms for all braids, and the Habiro–Mittag-Leffler bridge that would identify the cyclotomic tail with their sum. What is proved for every braid is the [splitting of the trace into a Laurent polynomial and a cyclotomic term](#meqou-geometry-and-mass:prop:gb-residue-spectral-sum).

**Empirical witness.** Cross-pipeline validation records relative differences at or below $10^{-9}$ on every checkpoint.

*Forward references (Chapter 12C).* The residue split of the graded trace on the confinement filtration is [Graded-trace residue split on the confinement filtration](#prop:graded-trace-residue-split).
