*(a)* Let $P(x) = \prod_{i<N}(1 - q^i x)$. Then $P(qx)(1 - x) = P(x)(1 - q^N x)$. Comparing coefficients of $x^{n+1}$,
$$
  (1 - q^{n+1})\,p_{N,n+1} = (q^N - q^n)\,p_{N,n} .
$$
The series $T_n = (-1)^n q^{n(n-1)/2}/(q)_n$ satisfy $(1 - q^{n+1})T_{n+1} = -q^n T_n$. So $\delta_n = p_{N,n} - T_n$ has $\delta_0 = 0$ and $(1 - q^{n+1})\delta_{n+1} = q^N p_{N,n} - q^n\delta_n$. By induction $q^N \mid \delta_n$, because $1 - q^{n+1}$ is a unit of $\mathbb{Z}[[q]]$.

In the same way $H(x) = P(x)^{-1}$ satisfies $H(qx)(1 - q^N x) = H(x)(1 - x)$, which gives $(1 - q^{n+1})h_{N,n+1} = (1 - q^{N+n})h_{N,n}$. The series $1/(q)_n$ satisfy $(1 - q^{n+1})/(q)_{n+1} = 1/(q)_n$. The same induction gives the second claim.

The recursion for $p_{N,n}$ also shows that $q^{n(n-1)/2}$ divides $p_{N,n}$: for $n < N$ the factor $q^N - q^n$ is divisible by $q^n$, and for $n \ge N$ it gives $p_{N,n+1} = 0$, since $p_{N,N+1} = 0$.

*(b)* The $n$-th term of $t^{em}I(m,e)$ is
$$
  (-1)^n\,\frac{q^{\,n(n+1)/2 - nm}}{(q)_n (q)_{n+e}} = q^{(1-m)n}\,T_n\cdot\frac{1}{(q)_{n+e}} .
$$
Let $c = 2|m| + |j| + 2$.

For $n \ge c$ neither side has a contribution to $q^j$. Both $n$-th terms are divisible by $q^{\,n(n+1)/2 - nm}$, and this exponent exceeds $j$: it is at least $n\bigl(\tfrac{n+1}{2} - |m|\bigr) \ge n\cdot\tfrac{|j|+3}{2} > |j|$.

For $n < c$ the two $n$-th terms differ, by (a), by a multiple of $q^{\,N + (1-m)n}$. The exponent is at least $N - c|m| > |j|$ by the choice of $N$. So the coefficients of $q^j$ agree. $\square$
