For every integer $n \ge 1$, let $T(2, n)$ be the [closure](#def:braid-closure) of the positive two-strand braid $\sigma_1^n \in B_2$.

1. **Component count.** $T(2, n)$ has $\gcd(2, n)$ components: two if $n$ is even and one if $n$ is odd.
2. **Conway polynomial.** Its [Conway polynomial](#prop:positive-braid-genus) $\nabla_n(z) \in \mathbb{Z}[z]$ is uniquely determined by $\nabla_0 = 0$, $\nabla_1 = 1$, and $\nabla_{m+2}(z) = z\,\nabla_{m+1}(z) + \nabla_m(z)$. It is monic of degree $n - 1$, with $\nabla_8(z) = z^7 + 6z^5 + 10z^3 + 4z$.
3. **Seifert genus.** Its Seifert genus is $g\bigl(T(2, n)\bigr) = \bigl(n - \gcd(2, n)\bigr)/2$ (equivalently $k - 1$ for $n = 2k$ and $k$ for $n = 2k + 1$), attained by the connected closed-braid Seifert surface of Euler characteristic $\chi = 2 - n$. In particular, $T(2, 8)$ has $2$ components, genus $3$, and $\chi = -6$.
