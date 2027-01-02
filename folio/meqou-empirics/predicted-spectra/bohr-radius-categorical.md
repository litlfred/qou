**Proposition.** The dressed atomic :refterm[transfer matrix]{#meqou-standard-model:transfer-matrix-operator} $T^{\mathrm{dressed}} \in H_n(q)$ with eigenvalues $(q^{2k+1}, -q^{-(2k+1)})$ at electronic shell $k$ admits a candidate categorical length scale

$$
  a_{0}^{\mathrm{cat}}
  \;=\;
  \frac{\hbar}{m_{e}\,c\,\alpha_{EM}}
$$

at which a postulated kinetic Markov-trace contribution $\Phi_{1}^{\mathrm{kin}}$ and a postulated EM-coupling Coulomb contribution $\Phi_{1}^{\mathrm{Coul}}$ are equal:

$$
  \Phi_{1}^{\mathrm{kin}}(a_{0}^{\mathrm{cat}})
  \;=\;
  \Phi_{1}^{\mathrm{Coul}}(a_{0}^{\mathrm{cat}}).
$$

Evaluating this candidate uses $\alpha_{EM} = 1/(q\,[9]_q\,[10]_q)$ as the operator-selection LP weight of the EM force-carrier ([The bare electromagnetic coupling and the torus knots of genus $4$](#meqou-standard-model:prop:em-coupling-projection)). The dressed transfer matrix eigenvalues derive from the $B_3$ dressing of the bare $pe$ crossing. Evaluating $a_{0}^{\mathrm{cat}}$ at $q_0 \approx 1.11$ yields $5.29 \times 10^{-11}$ m.

This formulation identifies the structural layer of Bohr-virial physics. It establishes the relationship between the dressed transfer matrix eigenvalue structure and the archimedean energy scale. The absence of a per-generator additive decomposition into kinetic and Coulomb components constitutes a Hecke-algebraic gap. This obstructs immediate categorical closure.

A full categorical derivation requires defining $\Phi_{1}^{\mathrm{kin}}$ and $\Phi_{1}^{\mathrm{Coul}}$ as Hecke-algebraic objects. Five algebraic strategies exist:

1. **Symbolic crossing-type tracking.** Compute $V_i$ symbolically in $q$. Track the contributions of intra-atomic dressed versus inter-atomic bare crossings as distinct monomials.
2. **Spectral-gap matching.** Define purely Hecke-algebraic spectral gaps $\Delta_{\mathrm{kin}}(k) := \log|q^{2k+1}/q^{-(2k+1)}| = (4k+2)\log q$ and $\Delta_{\mathrm{Coul}} := \log|q/q^{-1}| = 2\log q$.
3. **Length-grading of the Hecke algebra.** Introduce an axiomatic length grading on $H_n(q)$. Assign length $\ell_b$ to bare generators $\sigma_{i,\mathrm{bare}}$ and $\ell_d \cdot (2k+1)$ to dressed generators $\sigma_{i,\mathrm{dressed},k}$.
4. **Gröbner–Shirshov spectral sequence decomposition.** Decompose the molecular Markov trace via the spectral sequence ([collapse of the Gröbner–Shirshov spectral sequence](#meqou-geometry-and-mass:prop:spectral-sequence-collapse)). The :refterm[curvature-rank]{#meqou-foundations:curvature-rank} does not split it further, since [every standard basis word has rank $\infty$](#meqou-geometry-and-mass:prop:bmw-section-infinite-curvature-rank), so the kinetic and Coulomb contributions are not separated by curvature rank.
5. **Functorial uniqueness from $q \to 1$ smoothness.** Demand the :refterm[archimedean realization functor]{#meqou-standard-model:archimedean-realization-functor} commutes smoothly with the $q \to 1$ limit. This recovers the standard Hartree formula $E_h = m_e c^2 \alpha_{EM}^2$.

The Gröbner–Shirshov spectral sequence and symbolic crossing-type tracking are the primary paths to resolving the multiplicative mixing of the transfer-matrix update.

**Reduction to the scale balance.** The balance above holds once the two components are read off [the Bohr model from the scale balance](#prop:bohr-model-from-scale-balance): take $\Phi_{1}^{\mathrm{kin}}(s) = 2\tau/s^{2}$, twice the kinetic term, and $\Phi_{1}^{\mathrm{Coul}}(s) = \kappa/s$, minus the Coulomb term. At the minimising radius $r_1$, with $\kappa r_1 = 2\tau$, the virial identity $2T + V = 0$ of that proposition is the equality $\Phi_{1}^{\mathrm{kin}}(r_1) = \Phi_{1}^{\mathrm{Coul}}(r_1)$. Under the two scale hypotheses $2 m_e \tau = \hbar^{2}$ and $\kappa = \alpha_{EM}\,\hbar c$, [the physical reading](#cor:bohr-model-physical-scale) gives $m_e\,\alpha_{EM}\,c\,r_1 = \hbar$, so $r_1 = a_{0}^{\mathrm{cat}}$. These components come from the scale balance, not from the dressed transfer matrix. The first scale hypothesis follows from the Dirac operator, whose mass for the electron is the calibration unit $\mathrm{Cal}_e = m_e$ ([kinetic scale from the Dirac operator](#cor:bohr-kinetic-scale-from-dirac)). What stays open is the rest of the list of premises in [the closure of the Bohr model](#rem:bohr-model-closure): the form of the balance and the kinetic coefficient $\tau n^{2}$; the Coulomb scale $\kappa = \alpha_{EM}\hbar c$ is not derived either.
