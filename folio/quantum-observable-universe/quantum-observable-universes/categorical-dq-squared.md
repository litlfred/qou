Over any [aether algebra](#def:aether-parameter) $R$ (with unit $q \in R^{\times}$), let $M$ be an $R$-module, let $d$ be an $R$-linear endomorphism of $M$ with $d^2 = 0$, and let $\pi_V$ be any $R$-linear endomorphism of $M$. The :refterm[$q$-deformed exterior derivative]{#categorical-q-ext-deriv} $d_q = q^{-1} d + (1 - q^{-1})\,\pi_V d$ satisfies, for every $\alpha \in M$,

$$
  d_q^2\alpha = (1 - q^{-1})\bigl(q^{-1}\, d\beta + (1 - q^{-1})\, \pi_V d\beta\bigr), \qquad \beta = \pi_V d\alpha .
$$

In particular $d_q^2\alpha = 0$ if $q = 1$ or $\pi_V d\alpha = 0$. The case of interest is $M = \Omega^\bullet(A)$ with $d$ the exterior derivative and $\pi_V$ a vertical projection, where $d_q^2 \colon \Omega^k(A) \to \Omega^{k+2}(A)$.

For the contact projection $\pi_V = \varTheta_A \wedge \iota_\xi$ of a Reeb derivation $\xi$, the description of $\pi_V d\alpha$ on horizontal forms through the Lie derivative along $\xi$ is the [horizontal-form conjecture for $d_q^2$](#conj:categorical-dq-squared-horizontal), and the closed curvature form of $d_q^2$ with its converse is the [curvature conjecture for $d_q^2$](#conj:categorical-dq-squared-curvature).
