Let $R$ be a commutative ring, $q \in R$ a unit, $z \in R$ and $h = q - q^{-1}$. Let $H_n$ be the Hecke algebra on $n$ strands with $\sigma_i^2 = h\,\sigma_i + 1$, and let $\mathrm{tr}_z$ be the [Markov trace](#prop:markov-trace-gram-determinant) with $\mathrm{tr}_z(1) = 1$ and $\mathrm{tr}_z(x\,\sigma_n) = z\,\mathrm{tr}_z(x)$ for $x \in H_n$.

1. *For $m \ge 1$ and $x \in H_m$,*
$$
  \mathrm{tr}_z\bigl(x\,(\sigma_m\sigma_{m+1})^2\bigr) - \mathrm{tr}_z\bigl(x\,\sigma_m^2\,\sigma_{m+1}^2\bigr) = (z - q)(z + q^{-1})\;\mathrm{tr}_z(x) .
$$
2. *A single return to an earlier generator makes no difference: for $x \in H_m$*
$$
  \mathrm{tr}_z(x\,\sigma_m\,\sigma_{m+1}\,\sigma_m) = \mathrm{tr}_z(x\,\sigma_m^2\,\sigma_{m+1}) , \qquad
  \mathrm{tr}_z(x\,\sigma_m\,\sigma_{m+1}\,\sigma_{m+2}\,\sigma_m) = \mathrm{tr}_z(x\,\sigma_m^2\,\sigma_{m+1}\,\sigma_{m+2}) .
$$
3. *The following are equivalent:*
   - *$\mathrm{tr}_z(xy) = \mathrm{tr}_z(x)\,\mathrm{tr}_z(y)$ for all $n$ and all $x, y \in H_n$;*
   - *$\mathrm{tr}_z\bigl((\sigma_1\sigma_2)^2\bigr) = \mathrm{tr}_z(\sigma_1^2)\,\mathrm{tr}_z(\sigma_2^2)$;*
   - *$\mathrm{tr}_z(\sigma_1^2) = \mathrm{tr}_z(\sigma_1)^2$;*
   - *$(z - q)(z + q^{-1}) = 0$.*

   *Then $\mathrm{tr}_z$ is the character with $\sigma_i \mapsto z$ for all $i$.*

There are two different questions here. As a map on $H_n$ the trace is not multiplicative already on two strands, by the third condition. But for words in which the generators come in increasing order it is always a [product with one factor for each generator](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation). Part 1 gives the exact error of this product for the word $(\sigma_m\sigma_{m+1})^2$, and the error is the same polynomial after every $x$. The case $x = 1$, $m = 1$ is also on [the page on the product at $z = q^3/(q^2+1)$](#thm:markov-trace-product). Over an integral domain the trace is a product for all words only in the two trivial cases $z = q$ and $z = -q^{-1}$, where the trace of a braid is $z$ to the power of its exponent sum. In [the picture of positive traces](#prop:markov-trace-positive-window) these are the two values with $k = 1$.

*In terms of links.* The closure of $(\sigma_1\sigma_2)^2$ is the trefoil knot, one closed curve. The closure of $\sigma_1^2\sigma_2^2$ is a chain of three rings. Both words have three strands and exponent sum $4$, so the link invariant that comes from $\mathrm{tr}_z$ has the same normalising factor for both. It tells them apart when $(z - q)(z + q^{-1}) \ne 0$.

The trace is Ocneanu's; see \cite{jones1987}.

*Example.* If $q^2 + 1$ is a unit, the error at $z = q^3/(q^2 + 1)$ is
$$
  (z - q)(z + q^{-1}) = -\frac{q^4 + q^2 + 1}{(q^2 + 1)^2} .
$$
