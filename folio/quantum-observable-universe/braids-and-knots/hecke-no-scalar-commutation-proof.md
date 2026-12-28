The idea is to let the Markov trace tell the elements apart, so that no basis of $H_3(q)$ is needed. Over any commutative ring in which $q$ and $1 + q^2$ are units, the Hecke tower carries a Markov trace $\mathrm{tr}$ with parameter $z = q^3(1+q^2)^{-1}$ (Theorem \ref{thm:markov-trace-ring-level}): it is linear, cyclic, normalised by $\mathrm{tr}(1) = 1$, unchanged by adding a strand, and $\mathrm{tr}(x\,\sigma_n) = z\,\mathrm{tr}(x)$ for $x$ on fewer strands. From these properties, $\mathrm{tr}(\sigma_1) = z$, $\mathrm{tr}(\sigma_1\sigma_2) = z^2$, $\mathrm{tr}(\sigma_2\sigma_1) = z^2$ by cyclicity, and $\mathrm{tr}(\sigma_1^2) = \mathrm{tr}\bigl((q - q^{-1})\sigma_1 + 1\bigr) = (q - q^{-1})z + 1$.

Suppose $\sigma_1\sigma_2 = \mu\,\sigma_2\sigma_1$. Taking traces gives $z^2 = \mu z^2$, and $z$ is a unit, so $\mu = 1$: the two generators would commute. The braid relation $\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$ then reads $\sigma_2\sigma_1^2 = \sigma_2^2\sigma_1$, and since both generators are invertible, $\sigma_1 = \sigma_2$. Then $\mathrm{tr}(\sigma_1^2) = \mathrm{tr}(\sigma_1\sigma_2)$, that is $(q - q^{-1})z + 1 = z^2$. Clearing the unit $(1+q^2)^2$, this says
$$
q^6 - (q - q^{-1})\,q^3(1 + q^2) - (1 + q^2)^2 \;=\; -(q^4 + q^2 + 1) \;=\; 0,
$$
against the hypothesis. So no scalar $\mu$ exists.

For distant generators the commutation $\sigma_i\sigma_j = \sigma_j\sigma_i$ is one of the defining relations of the Hecke algebra.

*The condition on $q$.* Put $x = q^2$, so that $q^4 + q^2 + 1 = x^2 + x + 1$. Since $x^3 - 1 = (x - 1)(x^2 + x + 1)$, a root of $x^2 + x + 1$ satisfies $x^3 = 1$, and it is not $1$ when $3 \neq 0$; conversely, in an integral domain a primitive cube root of unity makes the second factor vanish. For $q > 0$ in an ordered ring the sum $q^4 + q^2 + 1$ is positive. If $q^4 + q^2 + 1 = 0$ then $q^6 = 1$, so the condition holds for every $q$ that is not a root of unity.
