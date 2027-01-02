One polynomial identity in $A$ does all the work. It pins every eigenvalue to a root of a known polynomial, and the root-location statement is then a two-line computation with a real quadratic.

*The identity.* Put $Q(t) = (t - 2)\,t\,(t + 1)(t + 2)(t + 3)$. The matrix $A$ has integer entries, and $Q(A)$ is computed exactly as a product of five integer matrices; every entry comes out equal to $56$. This is (1). The constant is forced: $\Gamma$ is $4$-regular, so $A$ fixes the all-ones vector $\mathbf 1$ up to the factor $4$, and $Q(4) = 2 \cdot 4 \cdot 5 \cdot 6 \cdot 7 = 1680 = 56 \cdot 30$. So $Q(A) = Q(4) \cdot \tfrac{1}{30}J$, where $\tfrac1{30}J$ is the projection onto constant vectors.

*Eigenvalues.* Let $Av = \mu v$ with $v \ne 0$. Applying (1) to $v$ gives $Q(\mu)\,v = 56\,J v$, that is, $Q(\mu)\,v_i = 56 \sum_j v_j$ for every $i$.

- If $\sum_j v_j = 0$, choose $i$ with $v_i \ne 0$. Then $Q(\mu) = 0$, so $\mu$ is one of the roots $2, 0, -1, -2, -3$. Each of these has square at most $9$, and $9 < 12$. This is (2).
- If $\mu = 4$, then $Q(4)\,v_i = 56\sum_j v_j$ for all $i$, so all $v_i$ are equal to $56 \sum_j v_j / 1680$. This is (3). An eigenvector for $4$ is constant, so the graph is connected (the indicator vector of a component would be a non-constant eigenvector for $4$).

*Roots of the Ihara factor.* Let $\mu$ be real with $\mu^2 < 12$, and let $u$, with real part $x$ and imaginary part $y$, satisfy $1 - \mu u + 3u^2 = 0$. The imaginary part of the equation is $y\,(6x - \mu) = 0$. If $y = 0$, the real quadratic $1 - \mu x + 3x^2$ would have a real root, which needs discriminant $\mu^2 - 12 \ge 0$; this is excluded. So $y \ne 0$ and $6x = \mu$. The real part is $1 - \mu x + 3(x^2 - y^2) = 0$. Substituting $\mu = 6x$ gives $1 - 3x^2 - 3y^2 = 0$, that is, $x^2 + y^2 = 1/3$. Combined with (2), which gives $\mu^2 \le 9 < 12$, this proves (4). $\square$
