In the archimedean realisation, the :refterm[contact projections]{#contact-projection} $\pi_H$ and $\pi_V = \varTheta \wedge \iota_\xi$ of the [categorical Reeb derivation](#def:categorical-reeb) specialise to the *Reeb decomposition*. The contact form $\varTheta$ separates the $\mathrm{U}(1)$-fibre direction from the base, so forms split into vertical and horizontal parts. Let $\xi$ denote the *Reeb vector field*, characterised by $\iota_\xi d\varTheta = 0$ and $\varTheta(\xi) = 1$. Every differential $k$-form $\alpha$ ($k \geq 1$) on $M$ decomposes uniquely as

$$
  \alpha = \alpha_H + \varTheta \wedge \iota_\xi\alpha,
$$

where $\alpha_H := \pi_H\alpha = \alpha - \varTheta \wedge \iota_\xi\alpha$ is the *horizontal component* ($\iota_\xi\alpha_H = 0$) and $\alpha_V := \pi_V\alpha = \varTheta \wedge \iota_\xi\alpha$ is the *vertical component*. The horizontal forms are those that vanish on $\xi$; in degree one they are the forms annihilating the Reeb direction, dual to the distribution $H = \ker\varTheta$.

The Reeb vector $\xi$ also generates the $\mathrm{U}(1)$-action (the :refterm[maximal torus]{#maximal-torus}), and that action gives a second, different split: the :refterm[weight decomposition]{#weight-decomposition} $\alpha = \mathrm{wt}_0\alpha + \mathrm{wt}_{\neq 0}\alpha$ into the $\mathrm{U}(1)$-invariant part and the part of non-zero weight. The contact split records whether $\alpha$ contains the $\varTheta$ direction; the weight split records how $\alpha$ transforms under the flow of $\xi$. A horizontal form can carry non-zero weight, and a $\mathrm{U}(1)$-invariant form can have a vertical component, for instance $\varTheta$ itself.
