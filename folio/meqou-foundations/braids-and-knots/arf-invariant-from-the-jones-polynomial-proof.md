The idea is that at $t = i$ the braid generators act in a Clifford algebra. The Jones polynomial is a trace there, and expanding the product of the letters gives the sum of the signs $(-1)^{\theta(x)}$.

*Step 1: the algebra.* Let $s^2 = t$ and $t^2 = -1$. Then $s^4 = -1$ and $(s + s^{-1})^2 = 2$. Let $\omega_1, \dots, \omega_m$ satisfy
$$
  \omega_i^2 = -1, \qquad \omega_i\omega_{i+1} = -\omega_{i+1}\omega_i, \qquad \omega_i\omega_j = \omega_j\omega_i \ \text{ for } |i - j| \ge 2 .
$$
The products of different $\omega_i$ in increasing order are a basis of this algebra. Let $T$ take the coefficient of $1$. Then $T(ab) = T(ba)$, because the product of two basis elements has a coefficient of $1$ only if they are equal. Put $c = -(s + s^{-1})/2$, so $2c^2 = 1$, and send
$$
  \sigma_i \mapsto c\,(1 + \omega_i), \qquad \sigma_i^{-1} \mapsto c\,(1 - \omega_i) .
$$
These are inverse to each other, and the braid relations hold.

*Step 2: the trace is the Jones polynomial.* For a braid $b$ on $m + 1$ strands let $F(b) = \bigl(-(s + s^{-1})\bigr)^m\, T(b)$. Since $t^{-1} = -t$,
$$
  t^{-1}\sigma_i - t\,\sigma_i^{-1} \mapsto -2tc = t\,(s + s^{-1}) = s^3 + s = s - s^{-1},
$$
which is the crossing rule. The function $F$ does not change under conjugation. If $b$ uses only $\sigma_1, \dots, \sigma_{m-1}$, then $T(b\,\sigma_m^{\pm1}) = c\,T(b)$, and $-(s + s^{-1})\,c = 1$, so $F$ does not change under stabilisation either. It is $1$ for one strand. By uniqueness of the Jones polynomial, $F(b)$ is the value of $V$ at $t$.

*Step 3: expand.* In the product over the letters of the word choose $\pm\omega_{c(j)}$ for the letters with $x_j = 1$ and $1$ for the others. The coefficient of $1$ is zero unless every $\omega_i$ is chosen an even number of times, that is, unless $x$ is in the homology modulo $2$. For such $x$ the sign is $(-1)^{\theta(x)}$. To see this, sort the chosen factors by their index.

- Each negative letter gives one sign. This is the second sum of $\theta$.
- A factor $\omega_{i+1}$ that stands before an $\omega_i$ gives one sign when they are exchanged. These are the pairs with $c(j) - c(k) = 1$.
- After sorting, $2r$ equal factors multiply to $(-1)^r$. They form $r(2r - 1)$ pairs, which has the same parity as $r$. These are the pairs with $c(j) = c(k)$.

So $T(b) = c^\ell \sum_x (-1)^{\theta(x)}$. With $\ell = m + 2g$, $-(s + s^{-1})\,c = 1$ and $c^2 = 1/2$,
$$
  V_K(t) = 2^{-g} \sum_x (-1)^{\theta(x)} .
$$

*Step 4: the sign.* The number $\theta(x)$ is the linking number modulo $2$ of $x$ with a copy of $x$ pushed off the surface. Two bands between the same discs, and two bands that interleave at a common disc, give the terms $x_jx_k$, and the half twist of a negative band gives the terms $x_j$. So the bilinear form of $\theta$ is the Seifert form plus its transpose, which modulo $2$ is the intersection form of the surface. The boundary is connected, so this form is non-degenerate on the $2g$-dimensional homology. The sum of signs of such a quadratic form is $\pm 2^g$: its square is $\sum_{x, y} (-1)^{\theta(x + y) + \theta(x)}$, and the sum over $x$ is zero unless $y = 0$, when it is $2^{2g}$. So $V_K(i) = 1$ if $\theta$ takes the value $0$ more often, and $-1$ if it takes the value $1$ more often. Since $(1 - i)(1 - i^3) = 2$, we have $V_K(i) = 1 - 2\,W_K(i)$, and $W_K(i) = \mathrm{Arf}(K)$.

*Step 5: the value at $-1$.* At $t = -1$, $s = i$ the crossing rule of $V$ is that of the [Conway polynomial](#prop:positive-braid-genus) at $z = -2i$. For a knot the Conway polynomial has only even powers of $z$. So $V_K(-1) = \Delta_K(-1)$, and
$$
  \Delta_K(-1) = 1 - (1 + 1)(1 + 1)\,W_K(-1) = 1 - 4\,W_K(-1) .
$$
Since $-1 \equiv i$ modulo $1 + i$, the integers $W_K(-1)$ and $W_K(i)$ differ by a multiple of $1 + i$ in $\mathbb{Z}[i]$, hence by an even integer. So $\Delta_K(-1) \equiv 1 - 4\,\mathrm{Arf}(K)$ modulo $8$. $\square$
