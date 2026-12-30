The :refterm[canonical binding Lagrangian]{#skein-binding-lagrangian} is the :refterm[categorical action]{#meqou-foundations:categorical-action} $\mathfrak{S}_q = \mathrm{tr}(\mathcal{L}_q)$ evaluated on the field configuration $\psi = Z\mathfrak{p} \oplus N\mathfrak{n}$.

The :refterm[categorical Lagrangian]{#meqou-foundations:categorical-lagrangian} $\mathcal{L}_q = \mathcal{D}_\nabla^2 + \psi^* \otimes \mathcal{D}_\nabla\psi$ decomposes via the Frobenius--Hopf structure into gravity, gauge, and matter sectors. When the state $\psi$ is a multi-nucleon Hopf link, the evaluation of the topological trace yields the nuclear binding terms exactly, without phenomenological liquid-drop fitting.

**1. The factorised log-trace chain proxy and JSJ volume extrapolation.**
The binding is modelled on the Jaco-Shalen-Johannson (JSJ) decomposition of the $A$-nucleon knot complement. The leading mass term is volume-additive. The factorised log-trace chain proxy for the binding is conditional on the factorised-log-sum ansatz; it is not a central limit theorem:
$$
  \mathcal{L}_{\mathrm{qCLT}} = \alpha \sum_i \ln\lvert V_i\rvert,
$$
where $\alpha = \mathfrak{m}_e / (q_0(q_0-1))$ is the :refterm[aether]{#meqou-annexes:aether} scale, fixed by the :refterm[electron]{#electron-knot} mass and the unified :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0 \approx 1.1100$; it is not derived, since the map from categorical energy to MeV is still open. The $V_i$ represent the Markov traces of the two-nucleon sub-braids. The proxy uses no empirical Bethe-Weizsäcker parameters ($a_V, a_S, a_A, a_P$); its inputs are the Hecke channel traces, the ansatz and the scale $\alpha$.

**2. Derivation of Coulomb Repulsion.**
The Coulomb term arises organically from the $q$-deformed wedge product $\wedge_q$ in the gauge sector of $\mathfrak{S}_q$:
$$
  \int_A \mathrm{tr}_A(F_\nabla \wedge_q \star_q F_\nabla)
$$
The product automatically distinguishes same-chirality crossings (proton--proton, coefficient $q$) from mixed crossings (coefficient $(q + q^{-1})/2$), producing Coulomb repulsion directly from the geometry. The :refterm[mass identity]{#meqou-geometry-and-mass:mass-identity} then evaluates $\|\mathrm{tr}(\cdots)\|$ to give the electrostatic energy, reproducing the classic phenomenological Coulomb scaling without arbitrary fits.
