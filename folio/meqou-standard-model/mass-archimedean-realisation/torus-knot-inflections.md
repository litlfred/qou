*Let $p, q \ge 1$ be integers and $0 < r < 1$, and let*
$$
  \gamma(t) = \bigl((1 + r\cos qt)\cos pt,\; (1 + r\cos qt)\sin pt,\; r\sin qt\bigr).
$$
*This is the standard curve on a torus that winds $p$ times around the axis and $q$ times around the core; if $p$ and $q$ are coprime, it is the torus knot $T(p,q)$. Write $c = \cos pt$, $s = \sin pt$, $C = \cos qt$, $S = \sin qt$ and $\rho = 1 + rC$.*

1. *With the orthonormal frame $e_1 = (c, s, 0)$, $e_2 = (-s, c, 0)$, $e_3 = (0,0,1)$,*
$$
  \gamma' = -rqS\,e_1 + p\rho\,e_2 + rqC\,e_3, \qquad
  \gamma'' = -(rq^2C + p^2\rho)\,e_1 - 2pqrS\,e_2 - rq^2S\,e_3 .
$$
*This holds in every commutative ring with a derivation $D$ for which $p, q, r$ are constants and $Dc = -ps$, $Ds = pc$, $DC = -qS$, $DS = qC$.*
2. *Their cross product is*
$$
  \gamma' \times \gamma'' = -prq^2S(1 - rC)\,e_1 \;-\; rq\bigl(rq^2 + p^2\rho C\bigr)\,e_2 \;+\; p\bigl(2r^2q^2S^2 + \rho(rq^2C + p^2\rho)\bigr)\,e_3 .
$$
3. *The velocity is never zero, and the curvature of $\gamma$ vanishes at $t$ if and only if*
$$
  \cos qt = -1 \qquad\text{and}\qquad r = \frac{p^2}{p^2 + q^2} .
$$
*So the curve has no inflection when $r \ne p^2/(p^2+q^2)$. For $r = p^2/(p^2+q^2)$ it has exactly $q$ for $0 \le t < 2\pi$, at $t = (2k+1)\pi/q$ with $0 \le k < q$.*

Item 3 holds over every linearly ordered commutative ring, for $p, q \ne 0$, $0 < r < 1$ and elements with $c^2 + s^2 = 1$ and $C^2 + S^2 = 1$, if a product of two positive elements is positive; the condition on $r$ then has the form $(p^2+q^2)\,r = p^2$.
