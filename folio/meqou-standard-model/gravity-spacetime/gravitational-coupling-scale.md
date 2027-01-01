Keep the notation of [the trace field equation](#meqou-geometry-and-mass:prop:gravity-trace-equation-dim3), and give the weight a coefficient $c > 0$. For a real constant $\kappa \neq 0$, a contact form $\theta$ on $M^3$ and a connection $A$ let

$$
  \mathcal{A}_{\kappa, c}[A, \theta]
  \;=\; \kappa^{-1} \int_M R_\theta \; \theta \wedge d\theta
  \;+\; \int_M \bigl(1 + c\,\lvert f_\theta \rvert\bigr)\, f_\theta^2 \; \theta \wedge d\theta ,
$$

so that for $c = 1$ the second integral is the reading of the [$q$-weighted curvature–Levi functional](#meqou-foundations:def:q-yang-mills-levi) in contact dimension $3$, and $\mathcal{A}_{\kappa, 1}$ is the functional of the trace field equation. Fix $A$ and a constant $\mu > 0$.

1. The contact form $\theta$ satisfies $R_\theta = \kappa\,\lvert f_\theta\rvert^3$ if and only if $\mu\theta$ satisfies the same equation with $\mu^2\kappa$ in place of $\kappa$.
2. $\mathcal{A}_{\mu\kappa,\, \mu c}[A, \mu\theta] = \mathcal{A}_{\kappa, c}[A, \theta]$, and $\kappa / c$ is unchanged by $(\kappa, c) \mapsto (\mu\kappa, \mu c)$.

**Reading.** By (1), any two couplings of the same sign have the same solutions of the trace equation up to rescaling the contact form, so the trace equation cannot single out a value of $\kappa$ unless something else fixes the scale of $\theta$. By (2), a value of $\kappa$ has a meaning only relative to $c$: writing the weight with $c = 1$ chooses a unit for $\theta$, and $\kappa$ is measured in that unit. The [mass identity](#meqou-geometry-and-mass:def:mass-identity) contains neither a contact form nor a metric, so it does not relate this unit to the electron mass. Neither item determines $\kappa / c$. To obtain Newton's constant one needs a value of $\kappa / c$ and the unit of $\theta$ in terms of a mass; the paper derives neither.
