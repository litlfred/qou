Let $\mathcal{K}$ be the rank-$2$ $q$-difference module of the binding recurrence $[m+2]_q\,b_{m+2}=b_{m+1}+b_m$ ([the binding generating function](#prop:binding-genfun-qdifference)), and let $\mathcal{G}$ be the module of

$$
y_{m+2}-(2-q^{m+1})\,y_{m+1}+y_m \;=\; 0,
$$

the Stokes carrier of the resurgent coloured Jones series of [garoufalidis-gu-marino2021]. Their Newton polygons at $x = q^m = \infty$ are $\{\tfrac12,\tfrac12\}$ and $\{-1,+1\}$, so $\mathcal{K}\not\cong\mathcal{G}$. This block shows that passing to the tensor square of $\mathcal{K}$, with any twist of rank one, does not relate them either.

*Let $k$ be the fraction field of an integral domain, $p \in k$ a unit with $q = p^2$ and $q \ne q^{-1}$. Work over $k(t)$, $t^2 = q^m$, with the shift $t \mapsto p\,t$.*

1. *(One slope.) In a basis $e$, $\Phi e$ of $\mathcal{K}$, after the change of basis by $\mathrm{diag}(1, t)$, the shift is $t^{-1} V$ with $V$ invertible over the valuation ring at $t = \infty$. So $\mathcal{K}$ has one slope, and so has $\mathcal{K}^{\otimes 2}$.*
2. *(Irreducibility.) For a polynomial $g$ of positive degree the equation $\sigma(r)\,r = g\,r - 1$ has no solution $r \in k(t)$. So $\mathcal{G}$ has no submodule of rank one.*
3. *(No morphism.) For every $\chi \in k(t)$, a vector $u \in \mathcal{K}^{\otimes 2} \otimes \chi$ with $\Phi^2 u = (2 - q\,x)\,\Phi u - u$ is $0$. So every morphism from $\mathcal{G}$ to a rank-one twist of $\mathcal{K}^{\otimes 2}$ is $0$, the sign twist $(-1)^m$ and the twist by $[m]_q!$ included.*

*Proof.* (1) With $c = 1/[m+2]_q$ the shift of $\mathcal{K}$ has the columns $(0, 1)$ and $(c, c)$. The stated change of basis turns it into $t^{-1}V$, where $V$ has the columns $(0, 1)$ and $(\delta, \delta/t)$ with $\delta = c\,t\,\sigma(t)$. The degree of $[m+2]_q$ in $t$ is $2$, so $\delta$ has degree $0$ and is a unit at $t = \infty$. The tensor square has $t^{-2}\,V \otimes V$.

(2) Write $r = P/Q$ in lowest terms. Then $\sigma(P)P = g\,P\,\sigma(Q) - Q\,\sigma(Q)$, so $P$ and $\sigma(Q)$ divide each other, $\sigma(Q) = cP$ with $c$ constant, and $\sigma(P) + cQ = c\,g\,P$. The left side has degree at most $\deg P$, the right side $\deg P + \deg g$.

(3) Take the largest absolute value at $t = \infty$ of the coordinates as a norm. By (1), $\Phi$ multiplies the norm of every vector by one constant $|\lambda|$, and it multiplies the norm of the exterior square by $|\lambda|^2$. If $u \wedge \Phi u = 0$ then $u = 0$ by (2). Otherwise the equation gives $\Phi(u \wedge \Phi u) = u \wedge \Phi u$, so $|\lambda| = 1$, and then $|g|\,|u| = |g\,\Phi u| = |\Phi^2u + u| \le |u|$ with $|g| > 1$ forces $u = 0$. $\square$

**Morphisms in the other direction.** The dual of $\mathcal{G}$ is isomorphic to $\mathcal{G}$, and the dual of $\mathcal{K}^{\otimes 2}$ again has one slope, so the same argument excludes non-zero morphisms from a twist of $\mathcal{K}^{\otimes 2}$ to $\mathcal{G}$. This direction is not formalised.

**The slopes $\{+1, 0, -1\}$.** These belong to the tensor square of $\mathcal{K} \oplus \mathcal{K}\otimes[m]_q!$, whose two summands have different slopes, and not to $\mathcal{K}^{\otimes 2}$.

**The sign obstruction.** No combination $\alpha p_n+\beta q_n$ with $\alpha,\beta\ge 0$ and $p,q\ge 0$ can equal a sequence with a consecutive sign flip, because the left side lies in the non-negative cone. Hence non-negative combinations of the squares of solutions of $\mathcal{K}$ do not produce the alternating growing solution of $\mathcal{G}$, for which $y_{m+1}\sim -q^{m}y_m$. The twist by $(-1)^m$ does not help as long as $2-q^{m+1}$ is positive, which at the aether value of $q$ holds for $m \le 5$: there a sign flip is always followed by a same-sign pair, since $y_{m+2}y_{m+1} = (2-q^{m+1})\,y_{m+1}^2 - y_m y_{m+1} > 0$ whenever $y_m y_{m+1} < 0$, and the twist turns that pair into a flip. This holds over any ordered field.

**Median resummation.** McSpirit and Rolen prove that cusp forms of integral or half-integral weight, Eichler integrals of such cusp forms, and two periodic functions attached to weight-$\tfrac12$ Maass and Eisenstein data are holomorphic quantum modular forms whose modular obstruction is a Borel--Laplace sum of the asymptotic series at a cusp \cite[§1.1, Thm. 1.5]{mcspirit-rolen2025}. Those results apply to $\mathcal{G}$ or $\mathcal{K}$ only after their solutions are shown to lie in one of these classes, which is not known.
