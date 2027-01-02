The weights $q^{-(2m+1)}$ form a geometric progression. Multiplying $x$ by $q^{2}$ shifts the progression by one step, so the difference in (1) telescopes, and summing the weights gives the trace formula in (2).

(1) Substituting $qx$ and $x/q$ shifts the index $m$ by one, and the sum telescopes to its first term $h\ln(1+x)$. For uniqueness, $0 \le \ln(1+y) \le y$ for $y \ge 0$ and $\sum_m q^{-(2m+1)} = 1/h$ give $0 \le F(x) \le x$, so $F$ is continuous at $0$ from the right with $F(0) = 0$. If $G$ is another solution with these two properties, the difference $D = G - F$ satisfies $D(qx) = D(x/q)$; applied at $x q^{-2n-1}$ this gives $D(x) = D(x q^{-2n})$ for every $n$, and $x q^{-2n} \to 0$, so $D(x) = D(0) = 0$. For the coefficient equation $a_n(q^n - q^{-n}) = h\,c_n$: since $q^n - q^{-n} \neq 0$, $a_n = c_n\, h/(q^n - q^{-n}) = c_n/[n]_q$.

(2) $\mathrm{Tr}\,K = \sum_m q^{-(2m+1)} = 1/h$ ([the $q$-base proposition](#prop:mtower-q-base), item 2), so $h\,\mathrm{Tr}\,K = 1$, and $\mathrm{Tr}\ln(1+xK) = \sum_m \ln(1 + x q^{-(2m+1)})$ is the sum defining $F/h$; multiplying, $F(x)\,\mathrm{Tr}\,K = \mathrm{Tr}\ln(1+xK)$.

Each step above holds for real $q > 1$.
