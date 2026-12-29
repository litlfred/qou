Let $M$ be a module of forms over a commutative ring $R$ with a unit $q$. Let $d$, $\iota_\xi$, $\varTheta_A \wedge (-)$ and $\omega_V \wedge (-)$ be $R$-linear endomorphisms of $M$ satisfying the contact calculus of $\omega_V = d\varTheta_A$, the curvature of the contact splitting:

$$
  d^2 = 0, \quad \iota_\xi^2 = 0, \quad \varTheta_A \wedge \varTheta_A \wedge \beta = 0, \quad
  \iota_\xi(\varTheta_A \wedge \beta) = \beta - \varTheta_A \wedge \iota_\xi\beta, \quad
  d(\varTheta_A \wedge \beta) = \omega_V \wedge \beta - \varTheta_A \wedge d\beta, \quad
  \iota_\xi(\omega_V \wedge \beta) = \omega_V \wedge \iota_\xi\beta .
$$

For $\alpha \in M$ put $\gamma = \iota_\xi d\alpha$, which is the Lie derivative $[\xi, \alpha]$ when $\alpha$ is horizontal.

1. *The formula.* The [square of $d_q$](#prop:categorical-dq-squared) is
$$
  d_q^2\alpha = (1 - q^{-1})\bigl(q^{-1}\,\omega_V \wedge \gamma - \varTheta_A \wedge d\gamma\bigr).
$$
2. *Vanishing.* If $1 - q^{-1}$ acts injectively on $M$, then $d_q^2\alpha = 0$ if and only if $\omega_V \wedge \gamma = 0$ and $\varTheta_A \wedge d\gamma = 0$. If moreover $\omega_V \wedge \gamma = 0$ forces $\gamma = 0$, then $d_q^2\alpha = 0$ if and only if $\gamma = 0$.

The first component is horizontal and carries the curvature $\omega_V$; the second is vertical. The second does not vanish in general. On $\mathbb{R}^3$ with $\varTheta = dz - y\,dx$ and $\xi = \partial_z$, the function $f = xz$ has $\gamma = x$ and

$$
  d_q^2 f = (1 - q^{-1})\bigl(q^{-1}\,x\,dx \wedge dy - dz \wedge dx\bigr),
$$

whose last term, for $q \neq 1$, is not a multiple of $\omega_V = dx \wedge dy$. The [single-term formula for the operator $q^{-1} d + (1 - q^{-1})\,\varTheta \wedge \mathcal{L}_\xi$](#prop:dq-squared) concerns a different deformation, in which the Lie derivative replaces $\iota_\xi d$.
