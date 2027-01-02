| Classical probability | QOU non-commutative analogue |
|---|---|
| Sample space $(\Omega, \mathcal{F}, P)$ | $(H_\infty(q), \mathrm{tr}_M)$ — normalised trace, **not** faithful: $\mathrm{tr}_M$ vanishes on the three-row antisymmetriser ideal; the type II$_1$ factor is the GNS completion of the quotient |
| Random variable $X \colon \Omega \to \mathbb{R}$ | Braid :refterm[transfer matrix]{#meqou-standard-model:transfer-matrix-operator} $\sigma_i \in H_\infty(q)$ |
| Expectation $\mathbb{E}[X] = \int X\, dP$ | $\mathrm{tr}_M(\sigma_i)$ |
| Moment $\mathbb{E}[X^k]$ | $\mathrm{tr}_M(\sigma_i^k)$ |
| Joint moment $\mathbb{E}[X_1 X_2 \cdots X_k]$ | $\mathrm{tr}_M(\sigma_{i_1} \sigma_{i_2} \cdots \sigma_{i_k}) = J_K(q)$ — Jones polynomial of the closed braid $K$, up to writhe and loop normalisation |
| Independence | Product-state (tensor) locality: distant generators commute and their joint moments factor under $\mathrm{tr}_M$ (not Voiculescu freeness) |
| Distribution / CDF | Linear functional $p \mapsto \mathrm{tr}_M(p(\sigma_i))$ on polynomials |
| Cumulants | Free cumulants on the lattice of non-crossing partitions (Speicher) |
| Gaussian attractor of the CLT | Classical Gaussian limit under $\mathrm{tr}_M$ (exact fourth-moment probe; the $q$-Gaussian reading is refuted for $q \neq 1$). The operator $q$-Gaussian \cite{bozejko-speicher1991} exists only for $-1 \le q \le 1$; the Tsallis $q$-Gaussian \cite{marsh2006} is a different object |
| Variance | Second free cumulant $\kappa_2$; bounded by Féray–Méliot $O(1/\sqrt{n-3})$ for q-Plancherel |
| Free entropy $\chi$ (Voiculescu) | $\log$-asymptotic of moments — same form as Kashaev hyperbolic volume $\mathrm{Vol}(K) = 2\pi \lim_{N \to \infty} \log\lvert J_N(K)\rvert / N$ |
