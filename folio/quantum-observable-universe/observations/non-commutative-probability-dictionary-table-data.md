| Classical probability | QOU non-commutative analogue |
|---|---|
| Sample space $(\Omega, \mathcal{F}, P)$ | $(H_\infty(q), \mathrm{tr}_M)$ — type II$_1$ factor with faithful trace |
| Random variable $X \colon \Omega \to \mathbb{R}$ | Braid :refterm[transfer matrix]{#transfer-matrix-operator} $\sigma_i \in H_\infty(q)$ |
| Expectation $\mathbb{E}[X] = \int X\, dP$ | $\mathrm{tr}_M(\sigma_i)$ |
| Moment $\mathbb{E}[X^k]$ | $\mathrm{tr}_M(\sigma_i^k)$ |
| Joint moment $\mathbb{E}[X_1 X_2 \cdots X_k]$ | $\mathrm{tr}_M(\sigma_{i_1} \sigma_{i_2} \cdots \sigma_{i_k}) = J_K(q)$ — Jones polynomial of the closed braid $K$ |
| Independence | Voiculescu freeness (Jucys–Murphy elements at $q = 1$) |
| Distribution / CDF | Linear functional $p \mapsto \mathrm{tr}_M(p(\sigma_i))$ on polynomials |
| Cumulants | Free cumulants on the lattice of non-crossing partitions (Speicher) |
| Gaussian attractor of the CLT | q-Gaussian attractor of the q-CLT [`marsh2006`] |
| Variance | Second free cumulant $\kappa_2$; bounded by Féray–Méliot $O(1/\sqrt{n-3})$ for q-Plancherel |
| Free entropy $\chi$ (Voiculescu) | $\log$-asymptotic of moments — same form as Kashaev hyperbolic volume $\mathrm{Vol}(K) = 2\pi \lim_{N \to \infty} \log\lvert J_N(K)\rvert / N$ |
