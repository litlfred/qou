**Conjecture.** Let $\pi_V = \varTheta_A \wedge \iota_\xi$ be the :refterm[contact projection]{#contact-projection}, with $\xi$ the Reeb generator and $\varTheta_A(\xi) = 1$, and let $\alpha \in \Omega^k(A)$ be horizontal, $\iota_\xi\alpha = 0$. Then

$$
  \pi_V d\alpha = \varTheta_A \wedge [\xi, \alpha],
$$

where $[\xi, \alpha]$ is the Lie derivative along $\xi$. Consequently, by [the square of $d_q$](#prop:categorical-dq-squared), $d_q^2\alpha = 0$ whenever $q = 1$ or $[\xi, \alpha] = 0$, and on $\xi$-invariant horizontal forms $d_q$ reduces to $q^{-1} d$ and $d_q^2 = 0$.

The expected argument is Cartan's formula $\mathcal{L}_\xi = \iota_\xi d + d\,\iota_\xi$: for horizontal $\alpha$ the second term vanishes, so $\iota_\xi d\alpha = [\xi, \alpha]$, and wedging with $\varTheta_A$ gives the display. If moreover $[\xi, \alpha] = 0$, then $d\alpha$ is again horizontal and $\xi$-invariant, because $\mathcal{L}_\xi$ commutes with $d$, so the same reasoning applies to $d\alpha$.
