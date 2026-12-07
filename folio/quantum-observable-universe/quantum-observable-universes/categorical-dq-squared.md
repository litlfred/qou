For every $\alpha \in \Omega^k(A)$, the composition $d_q^2 = d_q \circ d_q \colon \Omega^k(A) \to \Omega^{k+2}(A)$ of the :refterm[$q$-deformed exterior derivative]{#categorical-q-ext-deriv} is

$$
  d_q^2\alpha = (1 - q^{-1})\bigl(q^{-1}\, d\beta + (1 - q^{-1})\, \pi_V d\beta\bigr), \qquad \beta = \pi_V d\alpha .
$$

In particular $d_q^2\alpha = 0$ if $q = 1$ or $\pi_V d\alpha = 0$.

Since $\pi_V$ is the :refterm[contact projection]{#contact-projection} $\varTheta_A \wedge \iota_\xi$, with $\xi$ the Reeb generator and $\varTheta_A(\xi) = 1$, a horizontal form $\alpha$ has $\pi_V d\alpha = \varTheta_A \wedge [\xi, \alpha]$, where $[\xi, \alpha]$ is the Lie derivative along $\xi$. So $d_q^2\alpha = 0$ whenever $q = 1$ or $[\xi, \alpha] = 0$, and on $\xi$-invariant horizontal forms $d_q$ reduces to $q^{-1} d$ and $d_q^2 = 0$.

The closed curvature form of $d_q^2$ and the converse, that $d_q^2 \neq 0$ for generic $\alpha$ when $q \neq 1$, are the [curvature conjecture for $d_q^2$](#conj:categorical-dq-squared-curvature).
