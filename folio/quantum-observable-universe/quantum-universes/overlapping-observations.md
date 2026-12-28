This example uses a fibre functor. The [definition](#def:observation) and the [calculus](#prop:observation-calculus) do not.

Let $V$ be the two-dimensional representation of $\mathrm{SU}_q(2)$ over a field, with $q = s^2$ not a root of unity, and let $h = q - q^{-1}$. By item 4 of the [braiding of the quantum group](#prop:r-matrix-braiding-structure), the braiding of $V$ with itself is $s^{-1}\sigma$, where $\sigma^2 = h\sigma + 1$. Closing one strand of $V$ gives $q + q^{-1}$, and closing the second strand of $\sigma$ gives $q^2$.

Let the probe be one bare strand that meets the particle once, $I = (V, \mathrm{id}, 1)$. On the particle $V \otimes V$, with crossing $\sigma_1$, the probe strand goes round both strands, $T = s^{-4}\, \sigma_2 \sigma_1^2 \sigma_2$, and the observation closes it. Write $\sigma_1^2 = h\sigma_1 + 1$. Closing $\sigma_2 \sigma_1 \sigma_2 = \sigma_1 \sigma_2 \sigma_1$ gives $q^2 \sigma_1^2$, and closing $\sigma_2^2 = h\sigma_2 + 1$ gives $q^2 h + q + q^{-1}$. After division by $s^4 = q^2$, the probe acts on two strands by

$$
  a + b\,\sigma_1, \qquad a = q + q^{-1} + q^{-1}h^2, \qquad b = h^2 .
$$

On three strands, observe strands $1, 2$ and then strands $2, 3$, or the other way round. The two observations act by $a + b\sigma_1$ and $a + b\sigma_2$. The scalars drop out of the commutator, which is

$$
  b^2\,[\sigma_1, \sigma_2] \;=\; h^4\,[\sigma_1, \sigma_2] \;\neq\; 0 .
$$

The two parts share strand $2$ and neither contains the other, so the calculus of observations does not make them commute. The size of the disagreement is $h^4$, which goes to zero as $q \to 1$.
