The point is a mismatch of sizes. On one side is a finite list of two-row partitions, fixed by $n$; on the other an infinite set of link types. A finite set cannot map onto an infinite one, so no labelling of link types by summands exists. What needs an argument is that the link types are infinitely many, and the Jones polynomial at a single value of $q$ is enough to see it.

*Counting the two-row partitions.* A two-row partition of $n$ is a pair $(a, b)$ with $a + b = n$ and $b \le a$. It is fixed by its second row $j = b$, which can be any integer with $0 \le j \le \lfloor n/2 \rfloor$, and each such $j$ gives the partition $(n - j, j)$. These two assignments are inverse to each other, so there are exactly $\lfloor n/2 \rfloor + 1$ two-row partitions. By [quantum Schur–Weyl duality](#meqou-foundations:prop:knot-eigenbasis-complete), $V^{\otimes n} \cong \bigoplus_\lambda V_\lambda \otimes S^\lambda$ over partitions $\lambda \vdash n$ with at most $\dim V = 2$ rows, so they label the summands.

*The weights.* The formula for $V_{\hat\beta}$ is the [Jones–Markov theorem](#meqou-foundations:thm:jones-markov-trace): $V_{\hat\beta} = [2]_q^{\,n-1} q^{-2w}\, \mathrm{tr}_M(\beta)$ and $\mathrm{tr}_M = \sum_\lambda y_\lambda \chi_\lambda$, with $y_\lambda$ zero exactly when $\lambda$ has three or more rows.

*Infinitely many link types.* Let $n \ge 2$, and let $\sigma = \sigma_{n-1}$ be the last generator of $B_n$. The closure of $\sigma^k$ is the torus link $T(2,k)$ together with $n - 2$ split unknots. Take the Jones polynomial at $q = 2$, which is not a root of unity. It is a rational number that depends only on the link type. By the formula above, its value on the closure of $\sigma^k$ is

$$
  a_k = \Bigl(\frac{5}{2}\Bigr)^{n-1} \frac{t_k}{4^k}, \qquad t_k = \mathrm{tr}_M(\sigma^k) .
$$

At $q = 2$ the quadratic relation is $\sigma^2 = \tfrac32 \sigma + 1$, and $t_0 = 1$; the Markov property at $x = 1$ gives $t_1 = z = q^3/(q^2+1) = \tfrac85$. Multiply the quadratic relation by $\sigma^k$ and take the trace: $t_{k+2} = \tfrac32 t_{k+1} + t_k$, which can be written

$$
  t_{k+2} + \tfrac12 t_{k+1} = 2 \bigl(t_{k+1} + \tfrac12 t_k\bigr), \qquad\text{hence}\qquad t_{k+1} + \tfrac12 t_k = \tfrac{21}{10}\, 2^k .
$$

Multiplying by $(5/2)^{n-1} 4^{-k}$ gives

$$
  4\, a_{k+1} + \tfrac12\, a_k = \Bigl(\frac{5}{2}\Bigr)^{n-1} \frac{21}{10}\, 2^{-k} .
$$

The right-hand sides are pairwise different. If the $a_k$ took only finitely many values, the left-hand sides would too. So the $a_k$ take infinitely many values, and the closures of the $\sigma^k$ have infinitely many link types.

*No surjection.* The image of the $\lfloor n/2 \rfloor + 1$ two-row partitions under any map is finite, so it is not the infinite set of link types of the closures. $\square$
