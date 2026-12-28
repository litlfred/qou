The main point is that the variance $V = 1 + hz - z^2$ measures how far the Markov trace is from being multiplicative, and that it vanishes exactly when the trace is a one-dimensional character.

*Item 1.* By the Hecke quadratic, $\sigma_i\sigma_i = h\sigma_i + 1$, so $\mathrm{tr}(\sigma_i\sigma_i) = h\,\mathrm{tr}(\sigma_i) + \mathrm{tr}(1) = hz + 1$. Since $\mathrm{tr}(\sigma_i) = z$, subtracting $\mathrm{tr}(\sigma_i)^2 = z^2$ gives $1 + hz - z^2$.

*Item 2.* Suppose $z^2 = hz + 1$ and send every generator to $z$. This respects the quadratic relation, because $z^2 = hz + 1$ is the same equation, and it respects the braid and far-commutation relations because its image is commutative. So it is an algebra homomorphism $\chi$ from the tower to $R$, with $\chi(\sigma_i^{-1}) = z - h$ the inverse of $z$. As a functional, $\chi$ is normalised, cyclic (its values multiply in a commutative ring), and satisfies the Markov axiom $\chi(x\sigma_n) = z\,\chi(x)$. The Markov trace with parameters $z$ and $h$ is unique ([recursive reducer](#prop:markov-trace-recursive-reducer)), so $\mathrm{tr} = \chi$, and $\mathrm{tr}(XY) = \chi(X)\chi(Y) = \mathrm{tr}(X)\,\mathrm{tr}(Y)$. Conversely, multiplicativity on $X = Y = \sigma_i$ forces $V = 0$ by item 1, so $V$ is exactly the obstruction.

*Item 3.* With $\mathrm{tr}$ multiplicative, both sides expand to the same product: the left side is $\mathrm{tr}(Y)\prod_i \mathrm{tr}(g_i) \cdot \mathrm{tr}(Y)^{k-1} = \mathrm{tr}(Y)^k \prod_i \mathrm{tr}(g_i)$, and the right side is $\prod_i \mathrm{tr}(Y)\,\mathrm{tr}(g_i)$, which is the same.

*Item 4.* Work modulo $V$, that is in the ring $R/(V)$, where $z^2 = hz + 1$. There the assignment $\sigma_i \mapsto z$ of item 2 is an algebra homomorphism $\chi$ from the tower to $R/(V)$. The trace of a basis word is computed by the Markov rules, and modulo $V$ each rule gives the value $z^{\ell}$ for a word of length $\ell$, which is the value of $\chi$. So $\mathrm{tr}(X) \equiv \chi(X)$ modulo $V$ for every $X$. Since $\chi$ is multiplicative, both differences are zero modulo $V$ by the computations of items 2 and 3. At $h = 0$ the factor $V$ is $1 - z^2$, which is why that factor appears in the leading coefficient of the application.

*Item 5.* Put $u = 1/(q^2+1)$. Then $hz = (q - q^{-1})q^3u = (q^4 - q^2)u = (q^4 - q^2)(q^2+1)u^2$, and
$$
  1 + hz - z^2 = \bigl((q^2+1)^2 + (q^6 - q^2) - q^6\bigr)u^2 = (q^4 + q^2 + 1)u^2 .
$$
$\square$
