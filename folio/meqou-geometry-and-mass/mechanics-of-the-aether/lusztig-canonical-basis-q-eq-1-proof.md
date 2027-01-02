The idea is that the bar involution changes $T_w$ only by shorter terms, so $C_w$ can be found one length at a time. At each length the equation to solve is an equation between Laurent polynomials, and asking for negative powers of $q$ only makes its solution unique.

**Step 1: the bar involution is triangular.** For every $w$, $\overline{T_w} = T_w + (\text{a combination of the } T_y \text{ with } \ell(y) < \ell(w))$. Take a reduced word $w = s_{i_1} \cdots s_{i_k}$, $k = \ell(w)$. Then $T_w = \sigma_{i_1} \cdots \sigma_{i_k}$ and $\overline{T_w} = \sigma_{i_1}^{-1} \cdots \sigma_{i_k}^{-1}$, with $\sigma_i^{-1} = \sigma_i - (q - q^{-1})$. By item 3 of [the standard basis](#meqou-foundations:prop:hecke-standard-basis), multiplying $T_y$ by $\sigma_i$ gives terms of length at most $\ell(y) + 1$. So a product of $j$ generators has terms of length at most $j$ only. Expanding $\overline{T_w}$, the term without a factor $q - q^{-1}$ is $T_w$, and every other term is a multiple of a product of fewer than $k$ generators.

It follows that for $x = \sum_{\ell(y) \le m} a_y T_y$ the coefficient of $\bar x$ at a $T_y$ with $\ell(y) = m$ is $\overline{a_y}$. Shorter terms of $x$ do not contribute to it, and neither do the other terms of length $m$.

**Step 2: uniqueness.** Let $C$ and $C'$ both have the properties in item 1 for the same $w$, and $x = C - C'$. Then $\bar x = x$ and all coefficients of $x$ lie in $q^{-1}R[q^{-1}]$. If $x \ne 0$, let $m$ be the greatest length that occurs in it, and $a_y \neq 0$ a coefficient with $\ell(y) = m$. By Step 1, $\overline{a_y} = a_y$. But $a_y$ has only negative powers of $q$ and $\overline{a_y}$ only positive ones, so $a_y = 0$, a contradiction. Hence $C = C'$.

**Step 3: existence over $\mathbb{Z}$.** Let $x = \overline{T_w} - T_w$. By Step 1 its terms have length less than $\ell(w)$, and $\bar x = -x$. We show that every $x$ with $\bar x = -x$ is $y - \bar y$, where the coefficients of $y$ lie in $q^{-1}\mathbb{Z}[q^{-1}]$ and the terms of $y$ are no longer than those of $x$. We use induction on the greatest length $m$ in $x$. A coefficient $a$ of $x$ at length $m$ satisfies $\bar a = -a$ by Step 1. So the coefficients of $a$ at $q^j$ and $q^{-j}$ are opposite, and the constant term $a_0$ satisfies $2a_0 = 0$, hence $a_0 = 0$ in $\mathbb{Z}$. With $b$ the part of $a$ in negative powers, $a = b - \bar b$. Let $y_0$ be the sum of these $b\,T_z$ over the $z$ of length $m$. Then $x - (y_0 - \overline{y_0})$ has only terms of length less than $m$ and changes sign under the bar involution, and the induction hypothesis applies to it.

Now put $C_w = T_w + y$ for this $x$. Since $\overline{T_w} = T_w + y - \bar y$,

$$
  \overline{C_w} = \overline{T_w} + \bar y = T_w + y = C_w ,
$$

and $C_w$ has the form asked for in item 1.

**Step 4: existence over $R$.** The argument of Step 3 for $a_0$ fails if $2$ is a zero divisor in $R$, so we use the result over $\mathbb{Z}$. The ring map $\mathbb{Z}[q, q^{-1}] \to R[q, q^{-1}]$ and $\sigma_i \mapsto \sigma_i$ give a ring map between the two Hecke algebras. It sends $T_w$ to $T_w$ and commutes with the bar involutions, because both composites agree on scalars and on generators. So the image of $C_w$ over $\mathbb{Z}$ has the properties in item 1 over $R$. By Step 2 it is the only element that has them. This proves item 1, and shows that the $p_{y,w}$ come from $\mathbb{Z}$.

**Step 5: bases.** For a unit $u$ of $R$, the matrix that expresses the $C_w(u)$ through the $T_y$ has the entry $1$ at $y = w$ and the entry $0$ at $y \ne w$ with $\ell(y) \ge \ell(w)$. Ordered by length, it is triangular with $1$ on the diagonal, so it is invertible over $R$. This proves item 2.

**Step 6: the value at $q = 1$.** For $u = 1$ the quadratic relation reads $\sigma_i^2 = 1$, so $\sigma_i \mapsto s_i$ defines a map $H_n(1) \to R[S_n]$. It sends $T_w$ to $w$, by a reduced word. So it maps a basis to a basis and is an isomorphism. It sends $C_w(1)$ to $\sum_y p_{y,w}(1)\,y$, and by item 2 these elements form a basis of $R[S_n]$. The numbers $p_{y,w}(1)$ are integers because $p_{y,w}$ has integer coefficients. $\square$
