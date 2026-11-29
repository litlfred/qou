**Proof sketch.** The two limits are restated rather than derived: what is missing is a formula for the affine coordinate $Z$ of a state as a function of $q$, for instance through the horizontal and vertical components $\alpha_H$ and $\iota_\xi\alpha$, together with the limits of those components as $q \to \infty$ and $q \to 1$. The rotation law $\mathcal{L}_\xi Z = J\hbar_q Z$ is taken from the $q$-Reeb flow example rather than computed in the chart.

Within the contact affine chart $U_\xi$
([contact affine chart](#def:contact-affine-chart)), let $Z$ be the
affine coordinate of a state.

1. **Deep-quantum origin** ($Z \to 0$): as $q \to \infty$ (collapsing
   :refterm[instanton]{#categorical-instanton}), the state becomes purely vertical
   ($\alpha_H \to 0$). The affine coordinate vanishes, locating the
   primordial fermion at the origin of the chart.

2. **Classical boundary** ($Z \to \infty$): as $q \to 1$ (classical
   vacuum), the state becomes purely horizontal
   ($\iota_\xi\alpha \to 0$, a boson). The affine coordinate
   diverges, pushing the state to the point at infinity of the
   $\mathbb{CP}^1$ fibre.

Furthermore, the $q$-deformed Reeb flow
([the $q$-Reeb flow example](#ex:q-reeb-flow)) rotates the phase of $Z$ at a rate
proportional to the quantum Planck constant:

$$
  \mathcal{L}_\xi Z = J\hbar_q Z,
$$

where $\hbar_q = 1 - q^{-1}$
([quantum Planck constant](#def:quantum-planck-constant)) and $J$ is
the complex structure on $H$.

Thus $q$ controls the
radial position in $\mathbb{P}(V)$, with the bosonic sector at the
boundary and the fermionic sector at the origin.
