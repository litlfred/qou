**Legendre derivation and the inertial mass.**
The relation $\mathfrak{E} = \mathfrak{m} \cdot c_q^2$ ([rest energy of a braid class](#cor:braid-rest-energy)) holds for a braid class because its [inertial mass](#def:braid-inertial-mass) is defined as its holonomy mass. Its kinematic part ([mass--energy equivalence](#meqou-foundations:prop:mass-energy)) is the rest-frame value of the [categorical Hamiltonian](#meqou-foundations:def:categorical-hamiltonian) along the causal cone of the Dirac operator. The ratio of horizontal spatial weight $q^{-1}$ to Reeb temporal weight $\hbar_q = 1 - q^{-1}$ fixes the cone speed $c_q = 1/(q - 1)$, and the worldline Legendre transform fixes $E(0) = m_{\mathrm{in}}\,c_q^2$ and $E(v)^2 - p(v)^2 c_q^2 = (m_{\mathrm{in}}\,c_q^2)^2$ for every coefficient $m_{\mathrm{in}}$. Setting $m_{\mathrm{in}}(\beta)$ equal to the Frobenius--Hopf holonomy mass $\mathfrak{m}(\beta)$ ([mass identity](#meqou-geometry-and-mass:def:mass-identity)) is a definition; an independent derivation through boosts is not available ([routes to an independent inertial mass](#rem:braid-inertial-mass-routes)). The resulting rest energy is distinct from the :refterm[crossing energy]{#crossing-energy} ([energy is not crossing energy](#rem:mass-energy-not-crossing-energy)).

**Regime behaviour of $\mathfrak{E} = \mathfrak{m} \cdot c_q^2$.**

| Regime          | $q$            | $c_q^2$         | Physics                                                          |
| --------------- | -------------- | --------------- | ---------------------------------------------------------------- |
| Deep-quantum    | $q \to \infty$ | $\to 0$         | Energy $\to 0$ for any mass                                      |
| Golden threshold | $\varphi^2$    | $\approx 0.382$ | Sub-relativistic: mass dominates energy                          |
| The observed universe | $q_0$     | $\approx 82.7$  | $\mathfrak{E} \approx 83\mathfrak{m}$: large amplification       |
| Near-classical  | $1.01$         | $10{,}000$      | Extreme amplification: tiny mass $\to$ large energy              |
| :refterm[Classical limit]{#meqou-foundations:classical-limit-functor} | $q \to 1^+$    | $\to \infty$    | $\mathfrak{E}/\mathfrak{m} \to \infty$: classical $E = mc^2$ with $c$ large |

At $q = q_0$, a braid class with mass $\mathfrak{m}$ has rest energy $\mathfrak{E} = \mathfrak{m}/(q-1)^2 \approx 83\mathfrak{m}$.

**Archimedean realisation.**
Over $\mathbb{C}$, the mass of a braid class is the traced loop integral of the Knizhnik--Zamolodchikov connection along the braid ([mass over $\mathbb{C}$](#meqou-geometry-and-mass:def:mass-identity-C)), and $\mathfrak{E}$ rescales it by $c_q^2 = 1/(q-1)^2$.
