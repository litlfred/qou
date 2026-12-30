The Diophantine equation $(m{-}1)(n{-}1) = 8$ with
$1 \leq m{-}1 \leq n{-}1$ admits only the factorisations
$8 = 1 \cdot 8$ and $8 = 2 \cdot 4$.  The remaining $4 \cdot 2$ and
$8 \cdot 1$ violate $m \leq n$ or recover the listed solutions by
the symmetry $T_{m,n} = T_{n,m}$ ([torus knots in general](#rem:torus-knot-prime-powers)).  Coprimality $\gcd(m,n) = 1$
holds in both cases, so $\{T_{2,9},\, T_{3,5}\}$ is the complete
list of genus-$4$ torus knots $T_{m,n}$ with $2 \leq m \leq n$. The two knots are different, because a torus knot determines its pair $\{m, n\}$: the Jones polynomial of $T_{m,n}$, multiplied by $q^2 - 1$, has four terms whose exponents give $m$ and $n$.

Since $m \leq n$ gives $(m-1)n \leq m(n-1)$, the minimum $\min\bigl(m(n-1), (m-1)n\bigr)$ equals $(m-1)n$, which is $1 \cdot 9 = 9$ for $T_{2,9}$ and $2 \cdot 5 = 10$ for $T_{3,5}$. A positive braid on $m$ strands that contains the full twist, as $(\sigma_0 \cdots \sigma_{m-2})^n$ does for $n \geq m$, has the [least number of crossings](#prop:box-braid-irreducibility) among all regular projections of its closure. So these are the crossing numbers. $\square$
