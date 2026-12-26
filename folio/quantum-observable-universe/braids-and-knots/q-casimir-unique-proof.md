The idea is that the part $FE$ is shared, so a Casimir-type element is decided by its Laurent polynomial $\phi$, and a Laurent polynomial is decided by its values at the points $1, q, q^2, \dots$, as long as the differences of these points can be cancelled.

*The scalar.* Let $Ev = 0$ and $Kv = uv$. Then $K^{-1}v = u^{-1}v$, so $K^m v = u^m v$ for every integer $m$, and $\phi(K, K^{-1})v = \phi(u, u^{-1})v$. The term $FE$ kills $v$. So $FE + \phi(K, K^{-1})$ acts on $v$ by $\phi(u, u^{-1})$.

*Differences of points.* Let $m < n$ and let $a \in R$ with $(q^n - q^m)a = 0$. The unit $q^m$ cancels, so $(q^{n-m} - 1)a = 0$. Multiplying by $q^{n-m} + 1$ gives $(q^{2(n-m)} - 1)a = 0$, and the hypothesis gives $a = 0$. So no difference $q^n - q^m$ is a zero divisor.

*A polynomial with the roots $q^N, q^{N+1}, \dots$ is zero.* This is an induction on the degree of $p \in R[X]$. A constant with a root is zero. Otherwise $q^N$ is a root, so $p = (X - q^N)g$, and $g$ has smaller degree unless it is zero, because $X - q^N$ is monic. For $n > N$ the equation $(q^n - q^N)g(q^n) = 0$ gives $g(q^n) = 0$ by the previous step. So $g$ has the roots $q^{N+1}, q^{N+2}, \dots$, and $g = 0$ by induction.

*Part 1.* Let $\phi$ and $\phi'$ have the same highest-weight values, that is, the same values at $u = q^n$ for all $n \ge 0$. For some $N$, the product $(\phi - \phi')X^N$ is an ordinary polynomial, and it vanishes at every $q^n$. By the previous step it is zero. Since $X^N$ is a unit of $R[X^{\pm1}]$, it follows that $\phi = \phi'$, and the two elements are equal.

*Part 2.* The $q$-Casimir element is the Casimir-type element with
$$
  \phi_0 = \frac{qX + q^{-1}X^{-1} - (q + q^{-1})}{(q - q^{-1})^2},
$$
and $\phi_0(q^{2j}, q^{-2j})$ is the stated value. For integers $a, b$,
$$
  (q^{a} - q^{-a})(q^{b} - q^{-b}) = q^{a+b} + q^{-(a+b)} - q^{a-b} - q^{b-a},
$$
and $a = j$, $b = j + 1$ identifies it with $[j]_q[j+1]_q$. By part 1, a Casimir-type element with these values is $C_q$.

*The hypothesis is needed.* Let $a(q^{2n} - 1) = 0$ with $a \neq 0$ and $n \ge 1$. The Laurent polynomials $aX^{2n}$ and $a$ are different. Their values at $q^k$ differ by $a(q^{2nk} - 1)$, which is a multiple of $a(q^{2n} - 1) = 0$. So they have the same highest-weight values. $\square$
