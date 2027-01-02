**Discussion**

This identification, granted stationarity, provides the master formula for computing numerical predictions about a confined bound state of $H_n(q)$. It governs binding energies, form factors, axial couplings, and magnetic moments.

**Three distinct ingredients are required.**

1. **The Frobenius Gram inverse $G^{-1}$** (read on the quotient $H_n/\mathrm{rad}\,\mathrm{tr}_M \cong \mathrm{TL}_n$, where the induced pairing is non-degenerate; on $H_n$ itself $\det G = 0$ exactly, the $(1^3)$ block being the radical)**.** The naïve Markov trace $\mathrm{tr}_M(O \cdot \rho(\beta_T))$ is not the physical expectation value of $O$. The Markov form is non-orthonormal on the NF basis, so dualisation requires the Gram inverse.
2. **The LP-active set $A^*(T)$.** Most of the $d = n!$ NF basis elements have zero shadow price ($y_i^* = 0$). Including them in the dual pairing pollutes the observable with off-shell contributions. Only the active channels carry physical weight.
3. **The shadow prices $u_i^* = y_i^*$.** By LP duality, the shadow price on channel $i$ is the marginal cost of saturating the Frobenius positivity constraint. These prices are exactly the weights that make $\langle O\rangle_T$ coincide with the physical expectation.

**Corollaries**

- **Corollary (g_A as an instance).** The axial coupling $g_A = \langle \sigma_A\rangle_{\mathfrak{p}} / \langle \sigma_V\rangle_{\mathfrak{p}}$ of the proton bound state is the ratio of two instances of the master formula at the LP-active set $A^*(\mathcal{B}_3)$.
- **Corollary (raw conjugation traces are zero-information).** The pattern $\mathrm{tr}_M(\beta \cdot X \cdot \beta^{-1})$ is cyclically equal to $\mathrm{tr}_M(X)$ and independent of $\beta$. The conjugation pattern must be replaced with the master formula.

**Evaluation**

Evaluating the master formula takes four steps:

1. **$G$, $G^{-1}$**: Evaluate the Frobenius Gram matrix and its inverse on the NF basis, restricted to the surviving two-row blocks (at $z = q^3/(q^2+1)$, $G$ is singular on all of $H_n$ with $\det G = 0$, so the inverse exists only on $H_n/\mathrm{rad} \cong \mathrm{TL}_n$).
2. **Active set and shadow prices**: Solve the operator-selection linear program to obtain $A^*$ and $u_i^* = y_i^*$.
3. **Observable coefficients $\langle O, b_j\rangle$**: Compute $\mathrm{tr}_M(O \cdot b_j)$ for each active $j$.
4. **Pair**: Compute $\langle O\rangle_T = \sum_{i,j \in A^*} u_i^* (G^{-1})_{ij} \langle O, b_j\rangle$, with the active set $A^*$ inside the non-degenerate quotient $H_n/\mathrm{rad}$.

**Generic-QOU sphaleron equilibrium, Sakharov exhaustion, and unique $(3, 7)$ cogenesis.** Pulling electroweak baryogenesis back to arbitrary odd visible color rank $r_V$, generations $N_g$, Higgs doublets $N_H$, and dark confining rank $r_D$ yields the exact closed-form sphaleron conversion rational $C_{\mathrm{sph}}(r_V, N_g, N_H) = 4[N_g(r_V + 1) + 2 N_H]/[N_g(r_V + 1)(3 r_V + 2) + 2 N_H(3 r_V + 4)]$, locked unconditionally inside the sharp envelope $4/(3 r_V + 4) < C_{\mathrm{sph}} < 4/(3 r_V + 2)$ (recovering $28/79$ in the Standard Model and $12/37$ in the broken phase), while right-handed neutrino equilibrium collapses to the universal law $C_{\mathrm{sph}}^{(\nu_R)} = 1/(r_V + 1)$ completely independent of $N_g$ and $N_H$. Over any commutative ring, net baryon generation vanishes identically whenever any single Sakharov condition fails, and CPT plus $S$-matrix unitarity forces $\sum B_i(\Gamma_i - \bar\Gamma_i) = 0$ if all channels share a single baryon number, proving algebraically that at least two distinct baryon-number channels are mandatory. Finally, under symmetric $1:1$ cogenesis ($r_V \Omega_{\mathrm{DM}} = c_{\mathrm{scale}} r_D \Omega_b$), testing odd dark ranks $r_D \in \{3, 5, 7, 9\}$ at $r_V = 3$ uniquely selects $(r_V, r_D) = (3, 7)$ — whose dark-baryon mass bracket $[14/3, 6]\,m_p$ is the sole odd-rank interval containing the Planck dark-to-baryon ratio $5.364 \pm 0.08$.
