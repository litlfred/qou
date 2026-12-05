The quarks are the two weights $u$ ($K = q$) and $d$ ($K = q^{-1}$) of the rank-two fibre $V$, so the weak slot of a three-strand [labelled](#def:labelled-mass-trace) word splits into the four weight sectors $uuu$, $uud$, $udd$, $ddd$ of $V^{\otimes 3}$. A word commutes with $K^{\otimes 3}$, so it acts on each sector. The **:defterm[sector mass]{#sector-labelled-mass}** of a sector $s$ is its share of the [mass](#def:mass-identity):

$$
  \mathfrak m_s(\beta) = F_{\mathrm{colour}}(\beta)\,\frac{\operatorname{Tr}_s\!\bigl(K^{\otimes 3}\beta\bigr)}{[2]_q^{3}},
$$

with $F_{\mathrm{colour}}$ the colour factor of the labelled mass (N30). On a sector $K^{\otimes 3}$ is the scalar $q^{3}$, $q$, $q^{-1}$ or $q^{-3}$, so $\mathfrak m_{uud}(\beta) = F\,q\operatorname{tr}_{W_p}(\beta)/[2]_q^3$ and $\mathfrak m_{udd}(\beta) = F\,q^{-1}\operatorname{tr}_{W_n}(\beta)/[2]_q^3$. The four sector masses sum to the mass, so this definition stands beside the [mass](#def:mass-identity) and changes no particle's mass and not $q_0$.

**The β-decay functional** is the sector mass of the neutron sector minus that of the proton sector, $\varepsilon(\beta_p, \beta_n) = \mathfrak m_{udd}(\beta_n) - \mathfrak m_{uud}(\beta_p)$: named choice N33 ([named choices](#sec:introduction-named-choices)). With it, conjecture C1 (the decay functional is the $T^3$ weight-trace difference) is a theorem (`QOU.QBeta.DecayConjectures.sectorDecay_isWeightTrace`). On the γγ element $V^3$ it is $-h\,(\chi_{(3)} + \chi_{(2,1)})(V^3)/[2]_q^3$, $h = q - q^{-1}$: equal weights on the two Hecke blocks, which is the shape of the isospin commutator $[E, F]$.

The four sectors cannot replace the mass: the proton sector carries only part of the trace of $V^3$ (about $41\%$ at $q_0$). The scored $Q_\beta$ uses $|\varepsilon|$: the sign of $\varepsilon$ is the orientation of the doublet ($u \leftrightarrow d$, the same flip as $q \leftrightarrow q^{-1}$), which is recorded and not adopted. The energy scale $E_0$ (C3) and the nucleon element $V^3$ (C2) are separate inputs.
