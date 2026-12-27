*A chain from the electron to the tau.* Suppose the muon mass satisfies $(1 - q^{-1})^2 m_\mu = V m_e$, where $V$ is the volume of the figure-eight knot, and suppose a dimensionless factor $n_F/d_F$ takes the muon to the tau, $d_F m_\tau = n_F m_\mu$. Then $d_F(q - 1)^2 m_\tau = q^2 n_F V m_e$ (`muon_anchored_tau_hecke_chain_cleared`). This is substitution. The first relation is the formula in [the lepton table](#prose:sm-params-lepton-masses), and $V$ enters only as an element of the base ring. No value of $n_F/d_F$ is derived; it is recorded in the Lean development as a premise class that holds two unspecified numbers and a strand count of at least three, and has no instance. [The preceding proposition](#prop:odd-torus-character-bend-strip) excludes a related formula, in which all three masses are proportional to $\chi_3, \chi_5, \chi_7$; it says nothing about $n_F/d_F$ when the first step is the relation above.

*Mirror asymmetry does not depend on a phase.* Let $q = r(c + \mathrm{i}s)$ with $r$ invertible and $c^2 + s^2 = 1$, so that $q^{-1} = r^{-1}(c - \mathrm{i}s)$. For numbers $n_+$ and $n_-$ of positive and negative crossings put $S = n_+q - n_-q^{-1}$ and let $S' = n_-q - n_+q^{-1}$ be the value for the mirror image. Then

$$
  |S|^2 - |S'|^2 = (n_+^2 - n_-^2)(r^2 - r^{-2}),
$$

in which $c$ and $s$ do not appear (`crossing_discriminant_gauss_phase_invariant`). So a rotation of $q$ in the complex plane cannot change this asymmetry, and it vanishes for $n_+ = n_-$.

*Mirror masses.* If a particle and its mirror image have masses $k\rho$ and $k\rho'$ with the same $k > 0$, the masses are equal exactly when $\rho = \rho'$ (`topological_mass_equality_iff_rho_bar_even`). When $\rho' = \rho(q^{-1})$, equal masses at a given $q$ thus require $\rho(q) = \rho(q^{-1})$ there. The asymmetry above is a different quantity and may be nonzero at the same time. Reading it as a CP asymmetry is an assumption that is not formalised. The related premise class in the Lean development holds only two equal numbers $\rho = \rho'$, and has no instance.
