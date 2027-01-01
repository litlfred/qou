*Let $k$ be a commutative ring with $\delta \in k$, and let $K$ be any [aether algebra](#def:aether-parameter) over $(k, \delta)$ — for instance the [aether ring](#def:aether-parameter) $k_q = k[x]/(x^2 - \delta x + 1)$ of the [Hecke relations](#prop:hecke-relations-from-braiding) — with $q, q^{-1} \in K$ satisfying $q q^{-1} = 1$ and $q + q^{-1} = \delta$. Define $s_n, u_n \in k$ by*

$$
  s_0 = 2,\; s_1 = \delta,\; s_{n+2} = \delta s_{n+1} - s_n, \qquad u_0 = 0,\; u_1 = 1,\; u_{n+2} = \delta u_{n+1} - u_n .
$$

*Then, with $[n]_q = \sum_{i<n} q^{\,n-1-2i}$ and $h = q - q^{-1}$:*

1. *$q^n + q^{-n} = s_n$, $q^n - q^{-n} = h\,u_n$ and $[n]_q = u_n$; so every q-integer and every $q^n + q^{-n}$ lies in $k$.*
2. *$h^2 = \delta^2 - 4$ and $1 + h^2 = \delta^2 - 3$.*
3. *$u_{n+1}^2 - u_n u_{n+2} = 1$, that is $[n+1]_q^2 - 1 = [n]_q[n+2]_q$.*
4. *$q(\delta - 2) = (q - 1)^2$.*
5. *If $\sigma_0, \sigma_1$ in a $K$-algebra satisfy the relations of $H_3(q)$, the mixed-crossing vertex $V = \sigma_0\sigma_1^{-1}$ satisfies $(V - 1)(V^2 + (\delta^2 - 3)V + 1) = 0$, a cubic with coefficients in $k$.*

**Proof.** All five come from the two relations $q q^{-1} = 1$ and $q + q^{-1} = \delta$, so $q$ and $q^{-1}$ are the two roots of $x^2 - \delta x + 1$. Multiplying $q^{n+1} + q^{-(n+1)}$ by $q + q^{-1}$ gives $q^{n+2} + q^{-(n+2)} + q^n + q^{-n}$, which is the recursion of $s_n$; the same computation with a minus sign gives the recursion of $u_n$ for $(q^n - q^{-n})/h$, stated without division as $q^n - q^{-n} = h u_n$. For the q-integers, splitting off the first or the last term of the sum gives $[n+1]_q = q[n]_q + q^{-n} = q^{-1}[n]_q + q^n$, and these two together give $[n+2]_q = \delta[n+1]_q - [n]_q$, again the recursion of $u_n$ \cite{kassel1995}. Item 2 is $h^2 = (q + q^{-1})^2 - 4qq^{-1}$. Item 3 is the Cassini identity of a unimodular second-order recursion: substituting $u_{n+3} = \delta u_{n+2} - u_{n+1}$ turns the left side at $n + 1$ into the left side at $n$, and at $n = 0$ it is $1$. Item 4 is $q\delta - 2q = q^2 + 1 - 2q$. Item 5 is the corpus cubic $(V - 1)(V^2 + (1 + h^2)V + 1) = 0$ with item 2 substituted. $\square$

Of the quantities in items 1 and 2, only odd powers of $h$ need the quadratic extension. Every quantity written as a polynomial in $q^n + q^{-n}$, $[n]_q$ and $h^2$ is therefore a polynomial in $\delta$ over the vacuum ring; a quotient such as $[3]_q/[2]_q^2$ lies there only once $\delta$ is inverted, and the classical point $q = 1$ is $\delta = 2$, where $\delta - 2$ vanishes to second order in $q - 1$. This does not cover the Markov parameter $z = q^3/(q^2 + 1)$, which the bar involution does not fix.
