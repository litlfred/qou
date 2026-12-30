**Idea.** The product $\beta\beta^{*} = \sigma_1\sigma_2^{-1}\sigma_1^{-1}\sigma_2$ looks like a four-letter word, but the braid relation makes it conjugate to the two-letter word $\sigma_1^{-1}\sigma_2$. A trace cannot tell conjugates apart, and on $\sigma_1^{-1}\sigma_2$ the Markov property finishes the computation.

**Step 1: a braid identity.** From $\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$, multiply by $\sigma_1^{-1}$ on the left and by $\sigma_2^{-1}$ on the right to get $\sigma_2\sigma_1\sigma_2^{-1} = \sigma_1^{-1}\sigma_2\sigma_1$. Hence $\sigma_2\sigma_1\sigma_2^{-1}\sigma_1^{-1} = \sigma_1^{-1}\sigma_2$. Each generator is a unit, with inverse $\sigma_i - h$, by the quadratic relation.

**Step 2: one cyclic move.** Moving the last letter of $\beta\beta^{*}$ to the front does not change the trace, so $\tau(\sigma_1\sigma_2^{-1}\sigma_1^{-1}\sigma_2) = \tau(\sigma_2\sigma_1\sigma_2^{-1}\sigma_1^{-1}) = \tau(\sigma_1^{-1}\sigma_2)$ by Step 1.

**Step 3: the Markov property.** $\tau(\sigma_1^{-1}\sigma_2) = z\,\tau(\sigma_1^{-1}) = z\,\tau(\sigma_1 - h) = z(z - h)$.

**Step 4: the block $[2,1]$.** Write the two generators on this block as $2 \times 2$ matrices with eigenvalues $q$ and $-q^{-1}$: the reduced Burau matrices rescaled by $-q^{-1}$. Multiplying out $\sigma_1\sigma_2^{-1}\sigma_1^{-1}\sigma_2$ and taking the trace gives $-1 - h^2$, once $qq^{-1} = 1$ is used. Since $h^2 = q^2 - 2 + q^{-2}$ and $[3]_q = q^2 + 1 + q^{-2}$, this is the same as $2 - [3]_q$. $\square$

No division is used: the inverses are $\sigma_i - h$, and the coefficients stay in $\mathbb{Z}[q, q^{-1}]$.
