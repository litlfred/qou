On $M(\lambda)$ the weights form a geometric progression starting at $q^\lambda$; summing their $n$-th powers gives the coefficients in closed form, and only the starting weight can spoil their symmetry under $q \mapsto q^{-1}$. The framing is a separate computation with the two stabilisation factors.

(4) have a closed form, and only the starting weight $q^\lambda$ of the progression can spoil their symmetry under $q \mapsto q^{-1}$. The framing clause of (4) is a separate computation with the two stabilisation factors.

(1) Substituting $qx$ and $x/q$ shifts the index $m$ by one, and the sum telescopes to its first term $h\ln(1+x)$. For uniqueness, $0 \le \ln(1+y) \le y$ for $y \ge 0$ and $\sum_m q^{-(2m+1)} = 1/h$ give $0 \le F(x) \le x$, so $F$ is continuous at $0$ from the right with $F(0) = 0$. If $G$ is another solution with these two properties, the difference $D = G - F$ satisfies $D(qx) = D(x/q)$; applied at $x q^{-2n-1}$ this gives $D(x) = D(x q^{-2n})$ for every $n$, and $x q^{-2n} \to 0$, so $D(x) = D(0) = 0$. Comparing coefficients of $x^n$ in the equation gives $a_n(q^n - q^{-n}) = h\,c_n$ with $c_n = (-1)^{n+1}/n$ the coefficients of $\ln(1+x)$; since $q^n - q^{-n} \neq 0$, $a_n = c_n\, h/(q^n - q^{-n}) = c_n/[n]_q$.

(2) $(q^{-2m} - q^{-2m-2})/q^{-2m-1} = q - q^{-1}$, and $(q^{-2m-1})^2 = q^{-2m}\,q^{-2m-2}$, so the node is the geometric midpoint. For an integer $\lambda$, $-\lambda-2 = \lambda$ iff $\lambda = -1$.

(3) $\mathrm{Tr}\,K = \sum_m q^{-(2m+1)} = 1/h$ ([the $q$-base proposition](#prop:mtower-q-base), item 2), so $h\,\mathrm{Tr}\,K = 1$, and $\mathrm{Tr}\ln(1+xK) = \sum_m \ln(1 + x q^{-(2m+1)})$ is the sum defining $F/h$; multiplying, $F(x)\,\mathrm{Tr}\,K = \mathrm{Tr}\ln(1+xK)$.

On $M(\lambda)$ the weights are $t\,q^{-2m}$ with $t = q^\lambda$. Expanding $\ln(1 + xK)$, the coefficient of $x^n$ in the trace is $(-1)^{n+1}/n$ times the geometric sum $\sum_m (t q^{-2m})^n = t^n/(1 - q^{-2n})$, and $\mathrm{Tr}\,K$ is the case $n = 1$ of that sum. For $|x|\,q^{\lambda} < 1$ the double sum over $m$ and $n$ converges absolutely, since its terms are at most $q^{-2m}(|x|q^\lambda)^n$ in absolute value, so the two sums may be exchanged and the resulting series is the Taylor series of the trace at $x = 0$. The quotient of this geometric sum by $\mathrm{Tr}\,K$ is
$$
  \frac{t^{n}}{1 - q^{-2n}} \cdot \frac{1 - q^{-2}}{t}
  = (tq)^{n-1}\,\frac{q - q^{-1}}{q^{n} - q^{-n}}
  = \frac{q^{(n-1)(\lambda+1)}}{[n]_q},
$$
using $1 - q^{-2n} = q^{-n}(q^n - q^{-n})$, so the $x^n$-coefficient of $\mathrm{Tr}\ln(1+xK)/\mathrm{Tr}\,K$ is $(-1)^{n+1}/n$ times this. The symmetric $q$-integer is unchanged by $q \mapsto q^{-1}$ (numerator and denominator both change sign), so the coefficient is bar invariant iff $q^{-(n-1)(\lambda+1)} = q^{(n-1)(\lambda+1)}$. Since $x \mapsto q^x$ is injective for $q > 1$, this holds for $n \ge 2$ iff $(n-1)(\lambda+1) = 0$, i.e. $\lambda = -1$. For the framing, a positive stabilisation $(n, w) \mapsto (n+1, w+1)$ multiplies the prefactor by $(1+q^2)q^{a+b}$ and the trace by $z$; a negative one $(n, w) \mapsto (n+1, w-1)$ multiplies them by $(1+q^2)q^{a-b}$ and $\bar z = z - h$. Since $(1+q^2)z = q^3$ and $(1+q^2)(z - h) = q^{-1}$, invariance under both reads $q^{a+b+3} = 1$ and $q^{a-b-1} = 1$, so $a + b = -3$ and $a - b = 1$, that is $a = -1$, $b = -2$; conversely these values satisfy both. Finally $(1 + q^{-2})\,q^{-a} = (1+q^2)\,q^{-2-a}$, which equals $(1+q^2)q^{a}$ iff $-2 - a = a$, i.e. $a = -1$.

Each step above holds for real $q > 1$.
