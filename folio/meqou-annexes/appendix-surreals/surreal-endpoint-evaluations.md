Let $\mathbf{QOU}_q$ denote the structure constants of the QOU (mass formula, $\mathcal{Q}$-values and the other observables that are rational functions of the :refterm[aether]{#aether} $q$), and for $q_0 \in \mathbf{No}$ that is not a pole let $\mathbf{QOU}_{q_0}$ be their values at $q = q_0$. With $\varepsilon = 1/\omega$, define
$$
  \mathbf{HeatDeath} := \mathrm{St}_{\mathrm{QOU}}\bigl(\mathbf{QOU}_{1 + \varepsilon}\bigr),
  \qquad
  \mathbf{BigBang} := \mathrm{St}_{\mathrm{QOU}}\bigl(\mathbf{QOU}_{\omega}\bigr),
$$
where $\mathrm{St}_{\mathrm{QOU}}$ applies the [standard-part map](#meqou-foundations:def:surreal-standard-part-functor) to each structure constant whose value is finite.

For a rational function $f$ with no pole at $q = 1$, $f(1 + \delta) - f(1)$ is infinitesimal for every positive infinitesimal $\delta$, so $\mathrm{st}\, f(1 + \delta) = f(1)$; in particular replacing $1 + \varepsilon$ by $1 + \varepsilon^{\omega}$ or any other $1 + \delta$ gives the same $\mathbf{HeatDeath}$. Likewise $\mathrm{st}\, f(\omega) = \lim_{q \to \infty} f(q)$ whenever that limit is finite. A structure constant with a pole at $q = 1$ (for example $c_q = 1/(q-1)$, with $c_{1 + \varepsilon} = \omega$) is infinite at $1 + \varepsilon$ and has no standard part.
