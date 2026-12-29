Huygens built his pendulum clock on one fact: the evolute of a cycloid is the same cycloid, moved by a translation, so a bob hung between cycloidal cheeks swings on a cycloid and keeps time whatever its amplitude \cite{huygens1673}. The equiangular spiral has the same self-reproducing property \cite{bernoulli1692} with a similarity in place of the translation: its evolute is the same spiral, turned and rescaled about the pole.

Work in the plane $R \times R$ over a commutative ring $R$. Write $J(x, y) = (-y, x)$ for the quarter turn about the pole, $u \cdot w = u_1 w_1 + u_2 w_2$ and $u \times w = u_1 w_2 - u_2 w_1$. For $a \in R$, the *spiral generator* is $A = a\,I + J$, so a point $p$ moving along the flow of $A$ has velocity $v = Ap$ and acceleration $Av$. Over $\mathbb{R}$ its integral curves are the curves $e^{at}(\cos t, \sin t)$, and one full turn multiplies the distance to the pole by $q = e^{2\pi a}$; this is the $q$-spiral.

**Proposition.** *For every $a \in R$ and every point $p \in R \times R$, with $v = Ap$:*

1. *$p \cdot v = a\,|p|^2$, $\;p \times v = |p|^2$ and $|v|^2 = (1 + a^2)\,|p|^2$;*
2. *$v \times Av = |v|^2$;*
3. *the point $e = a\,Jp$ satisfies $(v \times Av)\,(e - p) = |v|^2\, Jv$, and $e = p + Jv$; if $|v|^2$ is not a zero divisor in $R$, $a\,Jp$ is the only point satisfying this equation;*
4. *$A(a\,Jp) = a\,J(Ap)$;*
5. *when $a = 0$, $a\,Jp = 0$.*

Read over $\mathbb{R}$ with $p \neq 0$, these identities are the clock version of Huygens's theorem. By 1, the radius meets the tangent at a constant angle with cotangent $a$. By 2 and 3, $a\,Jp$ is the centre of curvature at $p$, since the cleared equation is the usual centre-of-curvature formula multiplied through by $v \times Av$. By 4, the similarity $a\,J$ carries the flow of $A$ to itself, so the centres of curvature move along the flow of $A$: the evolute of the $q$-spiral is the same spiral carried by $a\,J$, with the same angle and the same ratio $q$. By 5, at $a = 0$ the spiral is a circle and its evolute is the pole. This reading over $\mathbb{R}$ is not formalised; the identities 1 to 5 are.
