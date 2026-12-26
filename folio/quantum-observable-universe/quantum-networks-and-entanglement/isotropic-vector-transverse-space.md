Let $R$ be a commutative ring, $M$ an $R$-module and $B : M \times M \to R$ a symmetric bilinear form. Let $k, n \in M$ with
$$
  B(k, k) = 0, \qquad B(k, n) = 1 .
$$
Write $k^{\perp} = \{x : B(k, x) = 0\}$, which contains $Rk$ because $k$ is isotropic, and $T = \{x : B(k, x) = 0 = B(n, x)\}$ for the *transverse space*.

1. *(Quotient by the isotropic line.)* The form on $k^{\perp}$ does not see $Rk$: $B(x + ak,\, y + ck) = B(x, y)$ for $x, y \in k^{\perp}$ and $a, c \in R$. The map $x \mapsto x - B(n, x)\,k$ induces an $R$-linear isomorphism
$$
  k^{\perp}/Rk \;\cong\; T ,
$$
and this isomorphism carries the form induced on $k^{\perp}/Rk$ to the restriction of $B$ to $T$.
2. *(Splitting and rank.)* The map $x \mapsto \bigl((B(k, x), B(n, x)),\; x - (B(n, x) - B(n, n)B(k, x))\,k - B(k, x)\,n\bigr)$ is an $R$-linear isomorphism $M \cong R^2 \times T$. Hence, if $R$ satisfies the strong rank condition (every nonzero commutative ring does) and $T$ is free of finite rank, then
$$
  \operatorname{rank} T + 2 = \operatorname{rank} M .
$$
In particular, if $M$ has rank $4$, then $T$ has rank $2$.
3. *(A plane and one more direction.)* Let $w, E, a, b, u \in R$ with $uE = 1$ and $E^2 = w^2(a^2 + b^2)$. On $R^3$, let $T'$ be the set of $(e_0, e_1, e_2)$ with $e_0 = 0$ and $E e_0 - w^2(a e_1 + b e_2) = 0$. Then $t \mapsto (0, -tb, ta)$ is an $R$-linear isomorphism $R \cong T'$. So $T'$ is free of rank one on the explicit generator $(0, -b, a)$, and if $R$ satisfies the strong rank condition, $T'$ has rank $1$. This is the transverse space $T$ of part 2 for $M = R^3$, $B = \operatorname{diag}(1, -w^2, -w^2)$, $k = (E, a, b)$ and $n = (u, 0, 0)$: then $B(k, k) = E^2 - w^2(a^2 + b^2) = 0$, $B(k, n) = uE = 1$, and $B(n, e) = u e_0$ vanishes exactly when $e_0 = 0$, since $u$ is a unit.

Nothing is divided and $2$ is not inverted. The Gram matrix of $(k, n)$ is $\begin{pmatrix} 0 & 1 \\ 1 & B(n, n) \end{pmatrix}$, with determinant $-1$, and this is why the splitting in part 2 exists over any commutative ring. The freeness of $T$ in part 2 is a hypothesis. As an immediate consequence of the splitting, $T$ is always a direct summand of $M$, hence projective whenever $M$ is.

**Remark (classical count recovered).** For a Lorentzian form on a four-dimensional real space, a lightlike $k$ and the Lorenz condition $B(k, x) = 0$, the space $k^{\perp}/Rk$ is the textbook space of physical polarisations of a free massless vector field modulo gauge, of dimension $2$; in $2 + 1$ dimensions (part 3) it is $1$. The count $2$ matches the two helicities $\pm 1$ of a massless vector particle, exchanged by parity, in Wigner's classification \cite{wigner1939}. The statement uses only the two conditions on $k$ and $n$.
