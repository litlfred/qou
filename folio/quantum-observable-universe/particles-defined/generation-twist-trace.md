Let $K$ be a commutative ring with $q, q^{-1} \in K$, $q q^{-1} = 1$, and $h = q - q^{-1}$. Let $A$ be a $K$-algebra and $\sigma \in A$ a Hecke generator, $\sigma^2 = h\,\sigma + 1$, as in the [generation family](#prop:lepton-connector-monodromy), whose consecutive words differ by the twist $\sigma_0^2$. Then:

1. *Eigenvalues.* $X^2 - hX - 1 = (X - q)(X + q^{-1})$ for every $X$ in a commutative $K$-algebra, and in any commutative ring containing $\sigma$ the twist satisfies $(\sigma^2 - q^2)(\sigma^2 - q^{-2}) = 0$.
2. *Trace recurrence.* For every additive map $\mathrm{tr}\colon A \to K$ that is $K$-linear, every $k \ge 0$ and every $x \in A$,
$$
  \mathrm{tr}(\sigma^{k+2}x) \;=\; h\,\mathrm{tr}(\sigma^{k+1}x) + \mathrm{tr}(\sigma^k x).
$$
3. *The generation step.* The twist sends the pair $(\mathrm{tr}(\sigma x), \mathrm{tr}(x))$ to $(\mathrm{tr}(\sigma^3 x), \mathrm{tr}(\sigma^2 x)) = \bigl((h^2+1)\,\mathrm{tr}(\sigma x) + h\,\mathrm{tr}(x),\; h\,\mathrm{tr}(\sigma x) + \mathrm{tr}(x)\bigr)$. Its matrix has trace $h^2 + 2 = q^2 + q^{-2}$ and determinant $1$.
4. *The ratio of generations.* Put $a_k = \mathrm{tr}(\sigma^{2k}x)$. Then $a_{k+2} = (q^2 + q^{-2})\,a_{k+1} - a_k$. If $K$ is an Archimedean ordered ring, $q > 1$ and the $q^2$ component $a_1 - q^{-2}a_0$ is not zero, then $a_k \neq 0$ for all large $k$ and $a_{k+1}/a_k$ tends to $q^2$.

So every $K$-linear additive trace weight evaluated along the generation family, for instance the two-row Markov trace, which is linear by construction, obeys a linear recurrence whose roots are $q^2$ and $q^{-2}$. Over an ordered field with $q > 1$, the ratio of consecutive generations tends to $q^2$ whenever the $q^2$ component is nonzero. A per-generation factor much larger than $q^2$ cannot come from such a weight with one value of $q$ for all generations. A trace through a representation in which $\sigma$ satisfies another quadratic relation, such as the Burau representation, obeys the analogous recurrence with that relation's eigenvalues.
