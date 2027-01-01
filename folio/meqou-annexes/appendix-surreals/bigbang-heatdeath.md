The QOU framework is parameter-time-symmetric: the :refterm[aether]{#aether} $q \in \mathbb{R}_{>0}$ controls all dimensionful constants but does not evolve. A cosmological reading would identify $q$-flow with cosmic time $t$, with $q$ decreasing along $t$ and two endpoints:
- **Big Bang**: $q \to \infty$ ($\hbar_q \to 1$, quantum scale saturates classical scale). For $h^2 = (q - q^{-1})^2 \ge 1$ no odd vertex power, and so no nucleon, passes the confinement test.
- **Heat death**: $q \to 1^+$ ($c_q \to \infty$, all states causally connected). At $q = 1$ the γγ product $V^3$ is the vacuum, braids reduce to permutations and the mass scale vanishes, so the end state is massless.

The massless end state is what conformal cyclic cosmology requires of the end of an aeon. Along this direction $c_q = 1/(q-1)$ grows monotonically, so the arrow of time can be read as the direction of growing causal reach. That reading is an interpretation, not a derivation.

Both endpoints are singular limits in the archimedean sense. Standard physics treats these as unattainable.

The Big Bang and heat-death endpoints are the standard-part of evaluation at specific named surreals.

Let $\mathbf{QOU}_{1 + \varepsilon}$ be the surreal QOU at $q = 1 + \varepsilon$. Define
$$
  \mathbf{HeatDeath}_{1 + \varepsilon} := \mathrm{St}_{\mathrm{QOU}}(\mathbf{QOU}_{1 + \varepsilon}).
$$
1. **Heat death as named-surreal evaluation**: There is a functor $\mathbf{HeatDeath} := \mathbf{HeatDeath}_{1 + \varepsilon}\big|_{\varepsilon \to 0^+}$. This is evaluation at a specific transfinite surreal $\varepsilon^\omega$, composed with $\mathrm{St}$.
2. **Big Bang as evaluation at $q = \omega$**: $\mathbf{BigBang} := \mathrm{St}_{\mathrm{QOU}}(\mathbf{QOU}_{q = \omega})$.
3. **Both functors are well-defined**: The QOU mass formula and $\mathcal{Q}$-value derivations are rational in $q$, evaluating at any non-zero, non-pole element of $\mathbf{No}$. $\mathbf{HeatDeath}$ yields massless particles and equivalent knots. $\mathbf{BigBang}$ yields classical/quantum identification.
4. **Approximation by intermediate $\varepsilon$**: $\mathbf{QOU}_{1 + \varepsilon}$ for finite real $\varepsilon$ approximates $\mathbf{HeatDeath}$ to leading order.
5. **Aeon crossover (conjecture, open)**: in conformal cyclic cosmology the massless end of one aeon is identified with the start of the next. Here that would identify $\mathbf{HeatDeath}$ of one aeon with $\mathbf{BigBang}$ of the next, which needs a map sending $q \to 1^+$ to $q \to \infty$. The involution $q \mapsto q/(q-1)$ does this and fixes $q = 2$, but nothing in the corpus derives it.

If true, cosmological endpoints become objects in the category of archimedean QOUs. The Big Bang singularity is resolved into the standard-part of a surreal QOU. Observables near either endpoint are computed by perturbation in $\varepsilon$. Cosmological-time evolution $t \mapsto \mathbf{QOU}_{q(t)}$ becomes a functor from surreal times to archimedean QOUs.

The mathematical kernel is provable: $\mathrm{QOU}_q$ is rational in $q$, evaluation at non-pole $q \in \mathbf{No}$ is well-defined, and the standard-part produces well-defined archimedean QOUs. The interpretation requires a cosmological framework not developed in the main paper. Falsification requires showing structure constants have poles at $q = \omega$ or $q = 1$ in $\mathbf{No}$, which is false for rational formulas.
