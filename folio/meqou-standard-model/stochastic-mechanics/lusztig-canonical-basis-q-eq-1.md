Let $R$ be a commutative ring and $n \ge 1$. The Hecke algebra $H_n$ over $R[q, q^{-1}]$ has generators $\sigma_1, \dots, \sigma_{n-1}$ with $\sigma_i^2 = (q - q^{-1})\,\sigma_i + 1$ and the braid relations, and [the standard basis](#meqou-foundations:prop:hecke-standard-basis) $T_w$, $w \in S_n$. Write $\ell(w)$ for the number of inversions of $w$, and $x \mapsto \bar x$ for [the bar involution](#meqou-foundations:def:bar-involution), with $\bar q = q^{-1}$ and $\bar\sigma_i = \sigma_i^{-1}$.

1. *For every $w \in S_n$ there is exactly one element $C_w \in H_n$ with $\overline{C_w} = C_w$ and*

$$
  C_w = T_w + \sum_{\ell(y) < \ell(w)} p_{y,w}\,T_y , \qquad p_{y,w} \in q^{-1} R[q^{-1}] .
$$

   *The $p_{y,w}$ are images of polynomials in $q^{-1}\mathbb{Z}[q^{-1}]$ that do not depend on $R$.*

2. *Let $u$ be a unit of $R$, and let $H_n(u)$ be the Hecke algebra over $R$ with $q = u$. The elements $C_w(u) = T_w + \sum_y p_{y,w}(u)\,T_y$ form a basis of $H_n(u)$.*

3. *For $u = 1$ the map $\sigma_i \mapsto s_i$ is an isomorphism $H_n(1) \cong R[S_n]$. It sends $C_w(1)$ to*

$$
  c_w = w + \sum_{\ell(y) < \ell(w)} p_{y,w}(1)\,y , \qquad p_{y,w}(1) \in \mathbb{Z} ,
$$

   *and the $c_w$ form a basis of $R[S_n]$.*

The $C_w$ are the **Kazhdan–Lusztig basis** of $H_n$, in the normalisation of George Lusztig's canonical bases \cite{lusztig1990}. In terms of the polynomials $P_{y,w}$ of David Kazhdan and George Lusztig \cite{kazhdan-lusztig1979}, $p_{y,w} = q^{\ell(y) - \ell(w)} P_{y,w}(q^2)$. So $P_{y,w}(1) = p_{y,w}(1)$ is the coefficient of $y$ in $c_w$.

**What the theorem says about the limits.** By item 1, $C_w$ is $T_w$ up to terms with coefficients in $q^{-1}R[q^{-1}]$, so $C_w$ becomes $T_w$ at $q = \infty$, and bar-invariance determines $C_w$ from this value. By item 3 the same element has a value at $q = 1$ in the group algebra. So the $C_w$ join a basis at $q = \infty$, a basis of $H_n(u)$ at every unit $u$, and a basis of $R[S_n]$ at $q = 1$, all indexed by $S_n$. [The reverse limit](#prop:reverse-crystal-bar-image) treats the two ends $q \to 0$ and $q \to \infty$ for crystals.

**Example, $n = 2$.** Here $C_1 = 1$ and $C_{s} = \sigma_1 + q^{-1}$. Indeed $\sigma_1^{-1} = \sigma_1 - (q - q^{-1})$, so $\overline{\sigma_1 + q^{-1}} = \sigma_1 - q + q^{-1} + q = \sigma_1 + q^{-1}$. At $q = 1$ this gives the basis $1,\ 1 + s$ of $R[S_2]$. The sign character sends $1 + s$ to $0$, so it does not take the values $\pm 1$ on this basis, although it does on the basis of permutations.
