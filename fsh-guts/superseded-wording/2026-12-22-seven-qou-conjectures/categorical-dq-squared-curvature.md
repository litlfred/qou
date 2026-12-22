In the setting of [the square of $d_q$](#prop:categorical-dq-squared), the composition $d_q^2 \colon \Omega^k(A) \to \Omega^{k+2}(A)$ is given by

$$
  d_q^2\alpha =  q^{-1}(1 - q^{-1})\omega_V \wedge_q [\xi, \alpha],
$$

where $\omega_V = d\varTheta_A \in \Omega^2(A)$ is the curvature of the contact splitting $\Omega^k(A) = \pi_H\Omega^k(A) \oplus \pi_V\Omega^k(A)$ given by the :refterm[contact projections]{#contact-projection} $\pi_V = \varTheta_A \wedge \iota_\xi$, $\pi_H = \mathrm{id} - \pi_V$, and $[\xi, \alpha]$ is the Lie derivative along the generator $\xi$.

The composition vanishes if and only if $q = 1$ or $[\xi, \alpha] = 0$. For generic $\alpha$ with $q \neq 1$, $d_q^2 \neq 0$, so the $q$-deformed de Rham complex fails to be a cochain complex.

What is proved is the expansion of $d_q^2\alpha$ through $\pi_V d\alpha$ and the two vanishing cases. The closed form needs the two surviving terms of that expansion to combine into a single curvature term, and the converse direction further needs $\omega_V \wedge_q (\cdot)$ to be injective.
