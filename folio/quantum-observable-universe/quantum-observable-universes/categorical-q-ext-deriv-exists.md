Over any [aether algebra](#def:aether-parameter) $R$ (with unit $q \in R^{\times}$), let $\mathbf{C}$ be a preadditive $R$-linear category, and let $d \colon X \to Y$ and $\pi_V \colon Y \to Y$ be morphisms of $\mathbf{C}$ with $\pi_V$ idempotent, $\pi_V \circ \pi_V = \pi_V$. Put $\pi_H = \mathrm{id}_Y - \pi_V$. Then the morphism

$$
  d_q \;=\; q^{-1} d + (1 - q^{-1})\, \pi_V \circ d \;\colon\; X \to Y
$$

satisfies:

1. $\pi_H \circ d_q = q^{-1}\, \pi_H \circ d$: the horizontal part of $d_q$ is the horizontal part of $d$, rescaled by $q^{-1}$;
2. $\pi_V \circ d_q = \pi_V \circ d$: the vertical part of $d_q$ is the vertical part of $d$.

In particular, for a [quantum observable universe](#def:quantum-observable-universe) $(\mathbf{C}, A, \tau)$ with
:refterm[aether parameter]{#aether-parameter} $q$ and any vertical projection $\pi_V$ on $\Omega^{k+1}(A)$, the
[$q$-deformed exterior derivative](#def:categorical-q-ext-deriv)
$d_q \colon \Omega^k(A) \to \Omega^{k+1}(A)$ rescales the horizontal part of the de Rham differential by $q^{-1}$ and
leaves its vertical part unchanged. This includes the :refterm[contact projection]{#contact-projection} $\pi_V = \varTheta_A \wedge \iota_\xi$ whenever $\iota_\xi$ is a graded derivation with $\iota_\xi^2 = 0$ and $\varTheta_A(\xi) = 1$, since it is then idempotent.
