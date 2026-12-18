Over any [aether algebra](#def:aether-parameter) $R$ (with unit $q \in R^{\times}$), let $\mathbf{C}$ be a preadditive $R$-linear category, and let $d \colon X \to Y$ and $\pi_V \colon Y \to Y$ be morphisms of $\mathbf{C}$ with $\pi_V$ idempotent, $\pi_V \circ \pi_V = \pi_V$. Put $\pi_H = \mathrm{id}_Y - \pi_V$. Then

$$
  d_q \;=\; q^{-1} d + (1 - q^{-1})\, \pi_V \circ d
$$

is the unique morphism $D \colon X \to Y$ satisfying:

1. $\pi_H \circ D = q^{-1}\, \pi_H \circ d$: the horizontal part of the output is the horizontal part of $d$, rescaled by $q^{-1}$;
2. $\pi_V \circ D = \pi_V \circ d$: the vertical part of the output is the vertical part of $d$.

In particular, for any vertical projection $\pi_V$ on $\Omega^{k+1}(A)$, the [categorical $q$-exterior derivative](#def:categorical-q-ext-deriv) $d_q \colon \Omega^k(A) \to \Omega^{k+1}(A)$ is the unique morphism with (1) and (2). This includes the :refterm[contact projection]{#contact-projection} $\pi_V = \varTheta_A \wedge \iota_\xi$ whenever $\iota_\xi$ is a graded derivation with $\iota_\xi^2 = 0$ and $\varTheta_A(\xi) = 1$, since it is then idempotent.
