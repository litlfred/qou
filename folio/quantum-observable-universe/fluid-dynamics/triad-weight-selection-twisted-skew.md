*Let $R$ be a commutative ring and $q \in R^\times$ with $q^n - 1$ a unit for every $n \ge 1$. Say that $y \in \mathcal{O}_q(\mathrm{SU}(2))$ has weight $(a, m) \in \mathbb{Z}^2$ if $\theta_{u,v}\,y = u^av^m\,y$ for all $u, v \in R^\times$; the ordered monomial $\alpha^a\beta^b\gamma^c$ or $\delta^{-a}\beta^b\gamma^c$ has weight $(a, b-c)$. For a field $X \in \{X_+, X_-, X_0\}$ of [the invariance result](#prop:oq-su2-haar-bi-invariance), of weight $w_X = (1,-1)$, $(-1,1)$, $(0,0)$ respectively, and $x, y$ of weights $(a,m)$ and $(b,n)$, let $D_X(x, y) = h(x \cdot X y)$. Then:*

*(a) $D_X(x, y) = 0$ unless $(a,m) + (b,n) + w_X = (0,0)$. The same holds for three modes: $h(x \cdot y \cdot Xz) = 0$ unless the weights of $x, y, z$ and $w_X$ add to $(0,0)$.*

*(b) If $(a,m) + (b,n) + w_X = (0,0)$, then $D_X(x, y) = -q^{-(a+m)}\,D_X(y, x)$.*

*(c) Hence, on the same support, $D_X(x,y) - D_X(y,x) = (1 + q^{a+m})\,D_X(x,y)$ and $D_X(x,y) + D_X(y,x) = (1 - q^{a+m})\,D_X(x,y)$. If $R$ is a domain and $1 + q^{a+m} \neq 0$, the skew part vanishes exactly when $D_X(x,y)$ does.*

$D_X(x,y)$ is the transfer from the block of $y$ into the block of $x$ by transport along $X$. In the classical energy balance such transfers are skew: what one mode gains the other loses. Part (b) says that on $\mathcal{O}_q(\mathrm{SU}(2))$ this holds up to the single factor $q^{-(a+m)}$, the same for all three fields, and exactly when $a + m = 0$. By (c), replacing the transport by its skew part ([the skew form](#prop:skew-symmetrised-advection)) multiplies each coupling by a number that is never zero for $q > 0$ in an ordered field, so it opens and closes no channel. The statements concern the three named fields. Which couplings are nonzero, and at what rate energy moves, is not decided by weights alone.
