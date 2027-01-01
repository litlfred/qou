*Let $R$ be an ordered commutative ring.*

1. *Let $\mu, S_1, S_2, r_1, r_2 > 0$ and $H$ in $R$ satisfy $2\mu S_1r_1^2 = H^2 = 2\mu S_2r_2^2$. If $S_1 < S_2$, then $r_2 < r_1$.*
2. *Let $K > 0$, $0 < r < r'$, $E\,r = K = E'r'$ and $\delta > 0$. Then $E > E'$. If moreover $E - E' < 2\delta$, then*
$$
  \bigl(E - (E' + \delta)\bigr)^2 < \bigl(E' - (E' + \delta)\bigr)^2 .
$$
3. *If $\pi_0 \in R$ satisfies $25 < 8\pi_0$ and $7\pi_0 < 22$, then, with denominators cleared,*
$$
  \frac{27}{125} < \frac{3}{4\pi_0} < \frac14 < \frac{75}{256} .
$$

Item 1 describes a nucleus bound by a separation energy $S$ with a size set by $\hbar^2/(2\mu r^2) = S$: a model that binds too weakly makes the nucleus too large.

Item 2 is a warning for mirror nuclei. Let $E'$ be the Coulomb energy at the correct radius $r'$, and let the true displacement be $E' + \delta$, where $\delta$ comes from a charge-symmetry-breaking part of the strong force. A calculation that leaves out $\delta$ and uses too small a radius $r$ overestimates the Coulomb energy. The two errors have opposite signs, and if the first is less than twice the second, the wrong radius gives the better number. So agreement with a measured displacement does not confirm a radius, or the absence of $\delta$, unless one of them is checked separately. The same caution applies to the two lattice conjectures for ${}^3\mathrm{He}$ and ${}^3\mathrm{H}$, [the Watson pair energy](#conj:watson-fcc-thomson-blob-coulomb) and [the discrete Poisson energy](#conj:fcc-discrete-poisson-coulomb), where the length of the grid plays the part of the radius.

Item 3, with $\pi_0 = \pi$, compares charge shapes. For a unit charge of root-mean-square radius $r$ the electrostatic self-energy is $f/r$ in Gaussian units. The four numbers are $f^2$ for a uniform ball, a Gaussian, a thin shell and an exponential density. The shape alone moves $f$ from about $0.46$ to $0.54$.

> **Scope.** The self-energies behind item 3 are classical integrals and are not part of the Lean statement, which orders the four numbers. Which density a nucleus has is not derived. The Lean class `SpatialChargeDensityFromBraidTracePremise` names functions for the shape factor and the second moment with no condition on them, and has no instance. No measured radius enters.
