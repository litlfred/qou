The :refterm[canonical binding Lagrangian]{#skein-binding-lagrangian} starts from the :refterm[categorical action]{#meqou-foundations:categorical-action} $\mathfrak{S}_q = \mathrm{tr}(\mathcal{L}_q) + \mathrm{tr}(q \cdot R_{\int})$ evaluated on the field configuration $\psi = Z\mathfrak{p} \oplus N\mathfrak{n}$.

The :refterm[categorical Lagrangian]{#meqou-foundations:categorical-lagrangian} $\mathcal{L}_q = \mathcal{D}_\nabla^2 + \psi^* \otimes \mathcal{D}_\nabla\psi$ has two summands: the square $\mathcal{D}_\nabla^2$, whose trace is linear in the curvature, and the coupling of the state. It has no gravity part (the gravity summand $\mathrm{tr}(q \cdot R_{\int})$ of $\mathfrak{S}_q$ is added separately) and no gauge term of Yang--Mills type. When the state $\psi$ is a multi-nucleon Hopf link, evaluating the topological trace gives the ansatz for the nuclear binding terms without phenomenological liquid-drop parameters.

**1. The factorised log-trace chain proxy and JSJ volume extrapolation.**
The binding is modelled on the Jaco-Shalen-Johannson (JSJ) decomposition of the $A$-nucleon knot complement. The leading mass term is volume-additive. The factorised log-trace chain proxy for the binding is conditional on the factorised-log-sum ansatz; it is not a central limit theorem:
$$
  \mathcal{L}_{\mathrm{qCLT}} = \alpha \sum_i \ln\lvert V_i\rvert,
$$
where $\alpha = \mathfrak{m}_e / (q_0(q_0-1))$ is the :refterm[aether]{#meqou-annexes:aether} scale, fixed by the :refterm[electron]{#electron-knot} mass and the unified :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0 \approx 1.1100$; it is not derived, since the map from categorical energy to MeV is still open. The $V_i$ represent the Markov traces of the two-nucleon sub-braids. The proxy uses no empirical Bethe-Weizsäcker parameters ($a_V, a_S, a_A, a_P$); its inputs are the Hecke channel traces, the ansatz and the scale $\alpha$.

**2. Coulomb repulsion term.**
The Coulomb term is added to $\mathfrak{S}_q$ as part of the ansatz, modelled by the $q$-deformed wedge product $\wedge_q$:
$$
  \int_A \mathrm{tr}_A(F_\nabla \wedge_q \star_q F_\nabla)
$$
The $q$-deformed product assigns distinct coefficients to same-chirality crossings (proton--proton, coefficient $q$) and mixed crossings (coefficient $(q + q^{-1})/2$), encoding an electrostatic repulsion term. This term is not a summand of $\mathfrak{S}_q$, which has no term quadratic in the curvature. An ordinary Yang--Mills term, without these coefficients, appears in the spectral action of the finite spectral triple ([completeness theorem](#meqou-foundations:thm:generic-qou-completeness), item 5). The :refterm[mass identity]{#meqou-geometry-and-mass:mass-identity} then evaluates $\|\mathrm{tr}(\cdots)\|$ to obtain the corresponding electrostatic energy scale in terms of the same deformation parameter $q$.
