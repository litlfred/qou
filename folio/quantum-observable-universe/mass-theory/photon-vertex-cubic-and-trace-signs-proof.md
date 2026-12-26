All four parts come from one identity. A $2 \times 2$ matrix $M$ with $\det M = 1$ satisfies the Cayley--Hamilton relation
$$
  M^2 = (\operatorname{tr} M)\, M - 1 ,
$$
so every power of $M$ is a combination of $1$ and $M$, and every quantity that is linear in the powers obeys a two-term recursion with coefficient $\operatorname{tr} M$.

*The matrix of $V$.* Since $E_i^2 = \delta E_i$ and $q \cdot q^{-1} = 1$, one checks $(q - E_i)(q^{-1} - E_i) = 1 - \delta E_i + E_i^2 = 1$, so $q^{-1} - E_i$ is the inverse of $q - E_i$. Multiplying $q - E_0$ by $q^{-1} - E_1$ gives the matrix of $V$ displayed in the statement. Its determinant is $-q^2(1 - q^{-2}) + q^2 = 1$. Its trace is $1 - q^{-2} - q^2$, and since $h^2 = q^2 - 2 + q^{-2}$ this equals $-(1 + h^2)$.

*Part 1.* Put $t = \operatorname{tr} V = -(1 + x)$ with $x = h^2$. Cayley--Hamilton gives $V^2 = tV - 1$. Then
$$
  V^3 = V \cdot V^2 = tV^2 - V = t(tV - 1) - V = (t^2 - 1)\,V - t .
$$
Here $-t = 1 + x$ and $t^2 - 1 = (1 + x)^2 - 1 = x(2 + x)$. On the other side, substituting $V^2 = tV - 1$,
$$
  1 + x(V - V^2) = 1 + xV - x(tV - 1) = (1 + x) + x(1 - t)\,V = (1 + x) + x(2 + x)\,V .
$$
The two sides agree, so $V^3 = 1 + h^2 (V - V^2)$.

*Part 2.* Multiply $V^2 = tV - 1$ by $V^k$ and take traces: $\operatorname{tr} V^{k+2} = t \operatorname{tr} V^{k+1} - \operatorname{tr} V^k$, with $\operatorname{tr} V^0 = \operatorname{tr} 1 = 2$ and $\operatorname{tr} V = t$. The traces are therefore the sequence $2, t, t^2 - 2, t^3 - 3t, \ldots$ determined by $t$ alone. Substituting $t = -(1 + x)$ and running the recursion five times gives the five polynomials of the statement. For example, $\operatorname{tr} V^2 = (1 + x)^2 - 2 = x^2 + 2x - 1$, and $\operatorname{tr} V^3 = -(1 + x)(x^2 + 2x - 1) + (1 + x) = 2 - 3x^2 - x^3$.

*Part 3.* Now $R$ is ordered, $x = h^2 \geq 0$ and $6x < 1$. The sign of each polynomial is decided by its constant term, $-1$ or $2$, because the remaining terms are small. To make this precise, multiply $6x \leq 1$ by $x^{j} \geq 0$; this gives $6x^{j+1} \leq x^{j}$, so each power of $x$ is at most one sixth of the previous one, and $x$ itself is below $\tfrac16$. The bounds below are written with fractions for readability; multiplying through by a power of $6$ clears them, so no division takes place in $R$.

- $k = 1$: $-1 - x \leq -1 < 0$.
- $k = 2$: $x^2 + 2x - 1 \leq \tfrac{13}{6} x - 1 < \tfrac{13}{36} - 1 < 0$.
- $k = 3$: $2 - 3x^2 - x^3 > 2 - \tfrac{3}{36} - \tfrac{1}{216} > 0$.
- $k = 4$: $x^4 + 4x^3 + 2x^2 \leq \bigl(\tfrac{1}{216} + \tfrac{4}{36} + \tfrac{2}{6}\bigr) x \leq 4x$, so the trace is at most $-1 < 0$.
- $k = 5$: dropping the three negative terms, the trace is at most $5x^2 + 5x - 1 \leq \tfrac{35}{6} x - 1 < \tfrac{35}{36} - 1 < 0$.
- $k = 6$: dropping the three non-negative terms, the trace is at least $2 - 4x^3 - 12x^2 > 2 - \tfrac{4}{216} - \tfrac{12}{36} > 0$.

So among $k = 1, \ldots, 6$ the trace is non-negative exactly for $k = 3$ and $k = 6$, and it is strictly positive there.

*Part 4.* Multiplying out $(q - E_0)(q - E_1)(q - E_0)$ with $q q^{-1} = 1$ gives the swap matrix $S = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$. For any $M$, $\operatorname{tr}(SM) = M_{01} + M_{10}$, the sum of the off-diagonal entries. So $\operatorname{tr}(S \cdot 1) = 0$, and $\operatorname{tr}(SV) = q + (-q) = 0$. Multiplying $V^{k+2} = tV^{k+1} - V^k$ on the left by $S$ and taking traces gives $\operatorname{tr}(SV^{k+2}) = t\operatorname{tr}(SV^{k+1}) - \operatorname{tr}(SV^k)$. A sequence that starts $0, 0$ and obeys a linear two-term recursion is zero, so $\operatorname{tr}(SV^k) = 0$ for every $k$. $\square$

The reason part 4 holds for every $q$ is visible in the matrices: $V$ has antisymmetric off-diagonal part, and $S$ picks out exactly that part. The Cayley--Hamilton recursion keeps every power of $V$ in the span of $1$ and $V$, and both have vanishing off-diagonal sum.
