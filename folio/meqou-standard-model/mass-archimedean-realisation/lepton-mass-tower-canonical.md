*Let $\ell \in \{\mathfrak{e}, \mu, \tau\}$ be a charged lepton with canonical braid representative $K_\ell$. The lepton mass evaluates as:*

$$
  \mathfrak{m}(K_\ell)
  \;=\;
  m_e \cdot \mathcal{F}_\ell(q)
  \;=\;
  m_e \cdot \xi_\ell(q) \cdot \mathrm{Vol}_q^{\mathrm{tower}}(K_\ell).
$$

*The factor $\mathrm{Vol}_q^{\mathrm{tower}}$ was to be read in a per-braid mass tower, and no such tower gives the mass: by [the mass identity](#meqou-geometry-and-mass:def:mass-identity) the mass of a word is the modulus of its closed Markov trace, and a tower of positive singlet corrections subtracted from it cannot equal it. So $\mathrm{Vol}_q^{\mathrm{tower}}$ has no definition and the displayed formula is not yet meaningful.*

The atomic graded expansion evaluates nuclear mass by adding constituent nucleon masses to binding-energy corrections. Leptons lack nucleon constituents. The isolated lepton mass requires a separate canonical formula.

The operative period relation evaluates $m_\mu / m_e$ using the Kashaev limit $\mathrm{Vol}(4_1)/\hbar_{q_0}^2$ of the knot $4_1$ of the Higgs mass mechanism (a $+211.21\;\mathrm{ppb}$ forward prediction at proton-pinned $q_0$, with the ideal-layer muon-ratio pin held on hold). On both the primary three-strand link ladder ($e^- = \sigma_0\sigma_1\sigma_0 \to 2^2_1$, $\mu^- = \sigma_0^4\sigma_1^{-1} \to 4^2_1$, $\tau^- = \sigma_0^6\sigma_1^{-1} \to T(2,6)$) and the preserved two-strand torus-knot backup ladder ($T(2,3), T(2,5), T(2,7)$), direct operator-level Markov-trace ratios remain $O(1)$ (on the three-strand ladder the pivotal Markov-trace ratios at $q_0$ lie between $0.76$ and $1.32$), falsifying bare pre-limit trace ratios without period or resolvent dressing. The canonical $\mathcal{F}_\ell(q)$ must supply the missing magnitude at finite $q_0$.

**Two-constraint obstruction.**
Any working $\mathcal{F}_\ell(q)$ must satisfy two constraints simultaneously. 
1. **Nonzero on zero-volume torus closures.** In the primary three-strand ladder all three closures, $e^- \to T(2,2)$, $\mu^- \to T(2,4)$ and $\tau^- \to T(2,6)$, are torus links, and in the two-strand backup ladder ($T(2,3), T(2,5), T(2,7)$) all three are torus knots. Every lepton closure therefore has hyperbolic volume zero, and bare link or knot volume cannot reproduce the lepton hierarchy: the hierarchy has to come from a term that is nonzero on torus closures. 
2. **$O(10^2\text{--}10^3)$ mass ratios.** If $\xi_\ell(q)$ is a universal scalar, it cancels in inter-lepton ratios. The symmetric $\mathrm{Li}_2^q$ tower yields $O(1)$ ratios, missing CODATA \cite{codata2022} values by factors of $30$ to $130$. 

The symmetric $\mathrm{Li}_2^q$ tower lacks the $1/\hbar$ Kashaev blow-up required to supply the $O(10^2)$ magnitude.

**Faddeev $\Phi_q$ probe.**
Substituting the Faddeev quantum dilogarithm $\Phi_q$ injects the required $1/\hbar$ enhancement but fails to reproduce CODATA on isolated single-knot inputs: the $4_1$ evaluation diverges near the $\Phi_q$ convergence radius, while the two-strand backup $T(2,5)$ evaluation undershoots.

The isolated $\Phi_q$ per-braid tower cannot close the lepton mass ratios by itself; generation scaling requires the $4_1$ period coupling of the Higgs mass mechanism (for $m_\mu$) and the [canonical post-$\tau$ module-trace Koide resolvent](#prop:koide-fibre-generation-weight) ($Q = n^2/(3(n^2-2)) = 2/3$ from proved $\dim\tau(V) = 2$, in contrast to the pre-$\tau$ KMS-entangled single-triplet curve $Q_{\mathrm{piv}}(q) = 1/(3\,\operatorname{Tr}(\rho_K^2))$) for $m_\tau$.
