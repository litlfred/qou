The single input is the Hecke relation $\sigma^2 = h\sigma + 1$.

*Eigenvalues.* Expanding $(X - q)(X + q^{-1})$ gives $X^2 - (q - q^{-1})X - q q^{-1}$, and $q q^{-1} = 1$. Applied to $X = \sigma$, the Hecke relation says $(\sigma - q)(\sigma + q^{-1}) = 0$. In a commutative ring, $(\sigma^2 - q^2)(\sigma^2 - q^{-2})$ factors as $(\sigma - q)(\sigma + q^{-1})$ times $(\sigma + q)(\sigma - q^{-1})$, so it vanishes. The twist therefore acts by the squares of the generator's eigenvalues.

*Trace recurrence.* Write $\sigma^{k+2}x = \sigma^k(\sigma\sigma)x = \sigma^k(h\sigma + 1)x$. The scalar $h$ commutes with $\sigma^k$, since scalars are central in a $K$-algebra, so this is $h\,\sigma^{k+1}x + \sigma^k x$. The trace is additive and pulls scalars out, which gives the recurrence.

*The generation step.* The recurrence at $k = 0$ gives $\mathrm{tr}(\sigma^2 x) = h\,\mathrm{tr}(\sigma x) + \mathrm{tr}(x)$. At $k = 1$ it gives $\mathrm{tr}(\sigma^3 x) = h\,\mathrm{tr}(\sigma^2 x) + \mathrm{tr}(\sigma x)$; substituting the first line gives $(h^2 + 1)\,\mathrm{tr}(\sigma x) + h\,\mathrm{tr}(x)$. The matrix $\begin{pmatrix} h^2+1 & h \\ h & 1 \end{pmatrix}$ has trace $h^2 + 2 = q^2 - 2 + q^{-2} + 2$ and determinant $h^2 + 1 - h^2 = 1$, so its eigenvalues are $q^2$ and $q^{-2}$.

*The ratio of generations.* Applying the trace recurrence at $2k+2$, $2k+1$ and $2k$ and eliminating the odd powers gives $a_{k+2} = (h^2 + 2)\,a_{k+1} - a_k$. The characteristic polynomial has roots $q^2$ and $q^{-2}$, so by induction
$$
  a_{k+1} - q^{-2} a_k = q^{2k}\,u, \qquad a_{k+1} - q^2 a_k = q^{-2k}\,w, \qquad u = a_1 - q^{-2}a_0, \quad w = a_1 - q^2 a_0 .
$$
Subtracting, $(q^2 - q^{-2})\,a_k = q^{2k}u - q^{-2k}w$. If $u \neq 0$ and $q > 1$, the first term grows without bound in an Archimedean ring and the second is at most $|w|$ in absolute value, so $|a_k|$ grows without bound. The error $|a_{k+1} - q^2 a_k| = q^{-2k}|w|$ is at most $|w|$, so it is below any given multiple $\varepsilon |a_k|$ for large $k$. Without the Archimedean property the powers $q^{2k}$ need not be unbounded, and the limit can fail. $\square$

The closing remarks after the statement (the per-generation factor and the Burau analogue) are not part of the four numbered items. The Burau analogue is the same computation with the other quadratic relation.
