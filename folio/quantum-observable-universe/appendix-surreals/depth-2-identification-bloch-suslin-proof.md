The cobracket decides everything. It shows that the values $\mathrm{Li}_2(z)$ are too independent to fit in a space of finite dimension, and its kernel is the Bloch group, which Suslin's theorem identifies with $K_3^{\mathrm{ind}}$. The last item is a statement about functions and needs only the continuity of the dilogarithm up to the unit circle.

**Item 1.** The classes of $\mathrm{Li}_2(p)$, for the odd prime numbers $p$, are linearly independent modulo products in every model. The reason is that the largest prime in a relation can be seen by a valuation, and no other term can cancel it.

For a prime $\ell$, the $\ell$-adic valuation is a linear form on $\mathbb{Q}^\times \otimes \mathbb{Q}$. The map $\mathbb{Q}^\times \otimes \mathbb{Q} \to U$ is injective, so the valuation extends to a linear form $v_\ell$ on $U$. Applying a linear form $v$ to one factor of the cobracket gives a linear map $A/P \to U$, which sends the class of $\mathrm{Li}_2(z)$ to

$$
v(\log(1 - z)) \log z - v(\log z) \log(1 - z) .
$$

Suppose that $\sum_p c_p\, \mathrm{Li}_2(p) = 0$ modulo products, and let $m$ be the largest prime with $c_m \neq 0$. Take $v = v_m$. For a prime $p < m$, neither $p$ nor $p - 1$ is divisible by $m$, so its term is zero. For $p = m$ the valuation of $m$ is $1$ and that of $m - 1$ is $0$. What remains is $c_m \log(1 - m) = 0$ in $U$. But $m - 1 \geq 2$ has a prime divisor $\ell$, and $v_\ell(\log(1 - m)) \geq 1$. So $c_m = 0$, a contradiction. There are infinitely many odd primes, so the span has infinite dimension. By item 2 the space $K_3^{\mathrm{ind}}(F) \otimes \mathbb{Q}$ has finite dimension, so the two are not isomorphic.

**Item 2.** By [Borel's rank theorem](#thm:borel-rank-theorem), $K_2(F) \otimes \mathbb{Q} = 0$ and $K_3(F) \otimes \mathbb{Q}$ has dimension $r_2$. A Milnor symbol $\{a, b, c\} \in K_3(F)$ is the product of $\{a, b\} \in K_2(F)$ with $c$, so it is zero rationally. Hence $K_3^{\mathrm{ind}}(F) \otimes \mathbb{Q} = K_3(F) \otimes \mathbb{Q}$.

**Item 3.** Let $\varphi \colon \mathfrak{P}(F) \otimes \mathbb{Q} \to A/P$ be the injective map with $\varphi(\{z\}) = \mathrm{Li}_2(z)$. Its image is the span of the classes of the dilogarithms. The cobracket of $\varphi(\{z\})$ is $\log z \otimes \log(1 - z) - \log(1 - z) \otimes \log z$, which is the image of $z \wedge (1 - z)$ under the injection $a \wedge b \mapsto a \otimes b - b \otimes a$ of $\Lambda^2 F^\times \otimes \mathbb{Q}$ into $U \otimes U$. So $\varphi$ identifies the primitive part with the kernel of

$$
\mathfrak{P}(F) \otimes \mathbb{Q} \to \Lambda^2 F^\times \otimes \mathbb{Q}, \qquad \{z\} \mapsto z \wedge (1 - z) .
$$

This kernel is the rational Bloch group. By [Suslin's theorem](#thm:suslin-bloch-group) the Bloch map is an isomorphism of $K_3^{\mathrm{ind}}(F) \otimes \mathbb{Q}$ onto it. That theorem holds for every ring with many units, and an infinite field such as $F$ is one. The composite is the isomorphism of the statement, and the dimension is that of item 2.

**Item 4.** Put

$$
A = (U \otimes U) \oplus (\mathfrak{P}(F) \otimes \mathbb{Q}), \qquad ab = (a \otimes b + b \otimes a,\, 0) .
$$

The coproduct is the identity on $U \otimes U$. On the second summand it sends $\{z\}$ to half of the antisymmetric tensor $\log z \otimes \log(1 - z) - \log(1 - z) \otimes \log z$. This respects the five-term relations because $z \wedge (1 - z)$ does. The missing symmetric half is put into the first summand:

$$
\mathrm{Li}_2(z) = \Bigl( -\tfrac12 \bigl( \log z \otimes \log(1 - z) + \log(1 - z) \otimes \log z \bigr),\, \{z\} \Bigr) .
$$

Then $\Delta\, \mathrm{Li}_2(z) = -\log(1 - z) \otimes \log z$. The first component of $\mathrm{Li}_2(z)$ is a product, so the class of $\mathrm{Li}_2(z)$ modulo products is that of $\{z\}$. All products lie in the first summand, so $\mathfrak{P}(F) \otimes \mathbb{Q} \to A/P$ is injective.

**Item 5.** Write $z$ for $\sigma(z)$. For $q > 0$ one has $[n]_q \geq n$, so the terms of $\mathrm{Li}_2^q(z)$ are at most $1/n^2$ in absolute value when $|z| \leq 1$. As $[n]_q \to n$, dominated convergence gives $\mathrm{Li}_2^q(z) \to \sum_{n \geq 1} z^n / n^2$. It remains to see that this series is the analytic dilogarithm $-\int_0^1 \log(1 - tz)\, dt/t$, whose imaginary part enters

$$
D(z) = \operatorname{Im} \mathrm{Li}_2(z) + \log|z| \, \arg(1 - z) .
$$

For $|z| < 1$ this is the integration of the series of the logarithm term by term. For $|z| = 1$ and $z \neq 1$, take $rz$ with $r < 1$ and let $r \to 1$: the series converges to its value at $z$ by the same bound $1/n^2$, and the integral is continuous at $z$, because $1 - z$ has positive real part and so stays off the cut of the logarithm. $\square$
