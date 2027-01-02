A relation with constant coefficients controls how fast a sequence can change: it can grow or decay at most like a geometric series. The coefficient $[m+2]_q$ in the binding recurrence increases with $m$, and it makes the terms change faster than that. We use one property of the $q$-integers, $[m+1]_q \ge [m]_q + 1$. For the first convention this is $q^m \ge 1$. For the symmetric one it follows by induction from $[m+1]_q = q\,[m]_q + q^{-m}$ and $q + q^{-1} \ge 2$. In particular $[m]_q \ge m$, so $[m]_q$ exceeds every bound.

*A relation bounds one step.* Let $x$ be a positive sequence with $\sum_{j \le d} a_j x_{n+j} = 0$ for all large $n$, and put $S = \sum_j |a_j|$.

- Suppose that $x$ decreases. Let $a_i$ be the first non-zero coefficient. All other terms with a non-zero coefficient are at most $x_{n+i+1}$, so $|a_i|\,x_{n+i} \le S\,x_{n+i+1}$. Over two steps, $|a_i|^2\,x_m \le S^2\,x_{m+2}$ for all large $m$. So $x_{m+2}/x_m$ stays above a positive constant.
- Suppose that $x$ increases. Let $a_i$ be the last non-zero coefficient. In the same way $|a_i|^2\,x_{m+2} \le S^2\,x_m$ for all large $m$, so $x_{m+2}/x_m$ stays bounded.

We look at two steps and not one, because the ratio of neighbouring binding terms can differ between even and odd positions.

*Item 1, normalised terms.* All $b_m$ are positive. The recurrence gives $b_{m+1} \le [m+2]_q\,b_{m+2}$, and therefore
$$
  [m+3]_q\,b_{m+3} = b_{m+2} + b_{m+1} \le (1 + [m+2]_q)\,b_{m+2} \le [m+3]_q\,b_{m+2} .
$$
So $b$ decreases from $m = 2$ on. Then $[m+2]_q\,b_{m+2} = b_{m+1} + b_m \le 2 b_m$, and $b_{m+2}/b_m \to 0$. This contradicts the first bound.

*Item 1, unnormalised terms.* The recurrence shows that $f_{m+2} \ge f_{m+1}$ and $f_{m+2} \ge [m+1]_q\,f_m$. So $f$ increases and $f_{m+2}/f_m \to \infty$, which contradicts the second bound.

*Item 1, body terms.* Now $[m]_q = m$. For $n \ge 1$, dividing $f_{n+2} \ge (n+1) f_n$ by $n + 2$ gives
$$
  B_{n+2} \ge \frac{n(n+1)}{n+2}\,B_n \ge (n-1)\,B_n ,
$$
so $B_{n+2}/B_n \to \infty$. The sequence increases from $n = 3$ on, which means $n f_{n+1} \ge (n+1) f_n$, or $n^2 f_{n-1} \ge f_n$ after inserting the recurrence for $f_{n+1}$. This holds because $f_n = f_{n-1} + (n-1) f_{n-2} \le n f_{n-1}$. The second bound is contradicted again.

*Item 2.* By the Cayley–Hamilton theorem $M$ is a root of a monic polynomial $\sum_j a_j X^j$. Apply $\varphi(M^n \,\cdot\, v_0)$ to $\sum_j a_j M^j = 0$. The periods satisfy $\sum_j a_j\,\varphi(M^{n+j} v_0) = 0$ for every $n$, and the leading coefficient is $1$. By item 1 no binding sequence satisfies such a relation for large $n$.

*Item 3.* Take $V$ to be the space of all sequences, $M$ the shift $(Mx)_n = x_{n+1}$, and $\varphi(x) = x_0$. Then $\varphi(M^n x) = x_n$ for every sequence $x$. $\blacksquare$
