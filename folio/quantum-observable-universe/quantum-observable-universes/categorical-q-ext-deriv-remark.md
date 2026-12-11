The operator $d_q$ rescales the horizontal component of the output of $d$ by $q^{-1}$ and leaves its vertical component unchanged: with $\pi_V$ the vertical projection and $\pi_H = \mathrm{id} - \pi_V$,

$$
  \pi_H \circ d_q = q^{-1}\, \pi_H \circ d, \qquad \pi_V \circ d_q = \pi_V \circ d .
$$

These identities constrain the components of $d_q\alpha$, not the restriction of $d_q$ to horizontal or vertical inputs: on a horizontal form $\alpha$, $d_q\alpha$ differs from $q^{-1}d\alpha$ by $(1 - q^{-1})\,\pi_V d\alpha$, which need not vanish. The operator $d_q$ [exists](#prop:categorical-q-ext-deriv-exists) and is the [unique](#prop:categorical-q-ext-deriv-unique) morphism with these two components for fixed $d$, $\pi_V$ and $q$; the $q$-adjoint $\delta_q$ is its adjoint with respect to the dagger structure, and so is determined by $d_q$.

The instance used for observables is the :refterm[contact projection]{#contact-projection} $\pi_V = \varTheta_A \wedge \iota_\xi$ of the [categorical Reeb derivation](#def:categorical-reeb). It is a vertical projection whenever it is idempotent. The contact projection is idempotent in the classical contact model, where $\iota_\xi$ is a graded derivation with $\iota_\xi^2 = 0$ and $\varTheta_A(\xi) = 1$: then $\iota_\xi(\varTheta_A \wedge \iota_\xi\alpha) = \iota_\xi\alpha$, so $\pi_V^2 = \pi_V$.

For the contact projection the difference on horizontal inputs is real. A description by inputs, that $d_q$ acts as $q^{-1}d$ on horizontal forms, would need $d$ to carry horizontal forms to horizontal forms, and the contact projection does not allow that: on $\mathbb{R}^3$ with $\varTheta = dz - y\,dx$ and $\xi = \partial_z$, the function $z$ is horizontal, yet $dz$ has vertical part $\varTheta \wedge \iota_\xi dz = \varTheta$, so $d_q z = q^{-1}dz + (1 - q^{-1})\varTheta \neq q^{-1}dz$ for $q \neq 1$.
